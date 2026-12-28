# Patch the bundled Raylib source before it is compiled for desktop.
#
# Usage: Rscript tools/patch_raylib.R <path to raylib src directory>
#
# Each patch replaces an exact snippet of a source file (rcore.c unless the
# patch names another file). If a snippet is not found
# (e.g., after upgrading Raylib) the build stops, so the patch can be checked
# against the new source instead of being silently skipped.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Usage: Rscript patch_raylib.R <raylib src dir>")
patches <- list(
  # BeginMode2D() resets the modelview matrix without re-applying the HiDPI
  # screen scale (EndMode2D() does re-apply it), so 2D camera drawing ends up
  # at the wrong scale in HiDPI windows.
  list(
    old = paste0(
      "    rlLoadIdentity();               // Reset current matrix (modelview)\n",
      "\n",
      "    // Apply 2d camera transformation to modelview\n",
      "    rlMultMatrixf(MatrixToFloat(GetCameraMatrix2D(camera)));\n"
    ),
    new = paste0(
      "    rlLoadIdentity();               // Reset current matrix (modelview)\n",
      "    if (rlGetActiveFramebuffer() == 0) rlMultMatrixf(MatrixToFloat(CORE.Window.screenScale)); // Apply screen scaling if required [raylibr]\n",
      "\n",
      "    // Apply 2d camera transformation to modelview\n",
      "    rlMultMatrixf(MatrixToFloat(GetCameraMatrix2D(camera)));\n"
    )
  ),
  # CloseWindow() keeps the flags set with SetConfigFlags(), so a window
  # opened later in the same R session inherits them (e.g., stays hidden).
  list(
    old = "    CORE.Window.ready = false;\n    TRACELOG(LOG_INFO, \"Window closed successfully\");\n",
    new = paste0(
      "    CORE.Window.ready = false;\n",
      "    CORE.Window.flags = 0;      // Don't carry config flags over to the next window [raylibr]\n",
      "    TRACELOG(LOG_INFO, \"Window closed successfully\");\n"
    )
  ),
  # FileCopy() returns the result of SaveFileData(), which is true (1) on
  # success, but FileMove() only removes the source file when FileCopy()
  # returns 0. So FileMove() copied the file, kept the source, and returned
  # -1. Make FileCopy() return 0 on success and -1 on failure, like
  # FileRemove() and FileRename().
  list(
    old = paste0(
      "        if ((srcFileData != NULL) && (srcDataSize > 0))\n",
      "            result = SaveFileData(dstPath, srcFileData, srcDataSize);\n"
    ),
    new = paste0(
      "        if ((srcFileData != NULL) && (srcDataSize > 0))\n",
      "            result = SaveFileData(dstPath, srcFileData, srcDataSize)? 0 : -1; // 0 on success [raylibr]\n",
      "        else result = -1; // Source file could not be read [raylibr]\n"
    )
  ),
  # Without an audio device, music streams get no stream buffer, but
  # IsMusicValid() doesn't check the buffer, and SeekMusicStream() and
  # LoadSoundAlias() dereference it, which crashes R. Return early instead,
  # like the other audio functions do.
  list(
    file = "raudio.c",
    old = paste0(
      "    // Seeking is not supported in module formats\n",
      "    if ((music.ctxType == MUSIC_MODULE_XM) || (music.ctxType == MUSIC_MODULE_MOD)) return;\n"
    ),
    new = paste0(
      "    if (music.stream.buffer == NULL) return;    // No audio device or stream buffer [raylibr]\n",
      "\n",
      "    // Seeking is not supported in module formats\n",
      "    if ((music.ctxType == MUSIC_MODULE_XM) || (music.ctxType == MUSIC_MODULE_MOD)) return;\n"
    )
  ),
  list(
    file = "raudio.c",
    old = "    if (source.stream.buffer->data != NULL)\n",
    new = "    if ((source.stream.buffer != NULL) && (source.stream.buffer->data != NULL)) // No audio device or stream buffer [raylibr]\n"
  ),
  # GLFW unloads libGL in glfwTerminate(), which CloseWindow() calls, and
  # loads it again in the next InitWindow(). With Mesa, after 200 of these
  # cycles in one process glXGetFBConfigs() returns nothing, so no window
  # can be opened anymore (e.g. when running all examples in R CMD check on
  # Linux). Keep libGL loaded; the next glfwInit() reuses it.
  list(
    file = "external/glfw/src/glx_context.c",
    old = paste0(
      "    if (_glfw.glx.handle)\n",
      "    {\n",
      "        _glfwPlatformFreeModule(_glfw.glx.handle);\n",
      "        _glfw.glx.handle = NULL;\n",
      "    }\n"
    ),
    new = paste0(
      "    // Keep libGL loaded: unloading and reloading it in every glfwTerminate()\n",
      "    // and glfwInit() makes GLX fail after 200 windows with Mesa [raylibr]\n",
      "    _glfw.glx.handle = NULL;\n"
    )
  ),
  # The text functions below read or write outside the text or their buffer.
  # These are the fixes from Raylib's master branch (after 6.0), so they can be
  # removed once the bundled Raylib includes them.
  #
  # TextSubtext(): a negative position or length.
  list(
    file = "rtext.c",
    old = paste0(
      "const char *TextSubtext(const char *text, int position, int length)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if (text != NULL)\n"
    ),
    new = paste0(
      "const char *TextSubtext(const char *text, int position, int length)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if ((text != NULL) && (position >= 0) && (length > 0)) // [raylibr]\n"
    )
  ),
  # TextRemoveSpaces(): a text with several spaces.
  list(
    file = "rtext.c",
    old = paste0(
      "        for (int i = 0, j = 0; (i < MAX_TEXT_BUFFER_LENGTH - 1) && (text[j] != '\\0'); i++)\n",
      "        {\n",
      "            if (text[i] != ' ') { buffer[j] = text[i]; j++; }\n"
    ),
    new = paste0(
      "        for (int i = 0, j = 0; (i < MAX_TEXT_BUFFER_LENGTH - 1) && (text[i] != '\\0'); i++) // [raylibr]\n",
      "        {\n",
      "            if (text[i] != ' ') { buffer[j] = text[i]; j++; }\n"
    )
  ),
  # TextReplaceBetween(): a result that doesn't fit in the buffer.
  list(
    file = "rtext.c",
    old = paste0(
      "                strncpy(buffer, text, beginIndex + beginLen); // Copy first text part\n",
      "                if (replacement != NULL) strncpy(buffer + beginIndex + beginLen, replacement, replaceLen); // Copy replacement (if provided)\n",
      "                strncpy(buffer + beginIndex + beginLen + replaceLen, text + endIndex, textLen - endIndex); // Copy end text part\n"
    ),
    new = paste0(
      "                if ((beginIndex + beginLen + replaceLen + (textLen - endIndex)) < (MAX_TEXT_BUFFER_LENGTH - 1)) // [raylibr]\n",
      "                {\n",
      "                    strncpy(buffer, text, beginIndex + beginLen); // Copy first text part\n",
      "                    if (replacement != NULL) strncpy(buffer + beginIndex + beginLen, replacement, replaceLen); // Copy replacement (if provided)\n",
      "                    strncpy(buffer + beginIndex + beginLen + replaceLen, text + endIndex, textLen - endIndex); // Copy end text part\n",
      "                }\n",
      "                else TRACELOG(LOG_WARNING, \"Text with replacement is longer than internal buffer, use TextReplaceBetweenAlloc()\");\n"
    )
  ),
  # TextInsert(): a negative position.
  list(
    file = "rtext.c",
    old = paste0(
      "char *TextInsert(const char *text, const char *insert, int position)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if ((text != NULL) && (insert != NULL))\n"
    ),
    new = paste0(
      "char *TextInsert(const char *text, const char *insert, int position)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if ((text != NULL) && (insert != NULL) && (position >= 0)) // [raylibr]\n"
    )
  ),
  # TextInsert(): a position past the end of the text, or before its end, which also
  # dropped the rest of the text.
  list(
    file = "rtext.c",
    old = paste0(
      "            for (int i = 0; i < position; i++) buffer[i] = text[i];\n",
      "            for (int i = position; i < insertLen + position; i++) buffer[i] = insert[i - position];\n",
      "            for (int i = (insertLen + position); i < (textLen + insertLen); i++) buffer[i] = text[i];\n"
    ),
    new = paste0(
      "            if (position > textLen) position = textLen; // [raylibr]\n",
      "            for (int i = 0; i < position; i++) buffer[i] = text[i];\n",
      "            for (int i = 0; i < insertLen; i++) buffer[i + position] = insert[i];\n",
      "            for (int i = position; i < textLen; i++) buffer[i + insertLen] = text[i];\n"
    )
  ),
  # TextInsertAlloc(): a negative position.
  list(
    file = "rtext.c",
    old = paste0(
      "char *TextInsertAlloc(const char *text, const char *insert, int position)\n",
      "{\n",
      "    char *result = NULL;\n",
      "\n",
      "    if ((text != NULL) && (insert != NULL))\n"
    ),
    new = paste0(
      "char *TextInsertAlloc(const char *text, const char *insert, int position)\n",
      "{\n",
      "    char *result = NULL;\n",
      "\n",
      "    if ((text != NULL) && (insert != NULL) && (position >= 0)) // [raylibr]\n"
    )
  ),
  # TextInsertAlloc(): a position past the end of the text, or before its end, which also
  # dropped the rest of the text.
  list(
    file = "rtext.c",
    old = paste0(
      "        for (int i = 0; i < position; i++) result[i] = text[i];\n",
      "        for (int i = position; i < insertLen + position; i++) result[i] = insert[i - position];\n",
      "        for (int i = (insertLen + position); i < (textLen + insertLen); i++) result[i] = text[i];\n"
    ),
    new = paste0(
      "        if (position > textLen) position = textLen; // [raylibr]\n",
      "        for (int i = 0; i < position; i++) result[i] = text[i];\n",
      "        for (int i = 0; i < insertLen; i++) result[i + position] = insert[i];\n",
      "        for (int i = position; i < textLen; i++) result[i + insertLen] = text[i];\n"
    )
  ),
  # TextToPascal(): an empty text, or one that ends with an underscore.
  list(
    file = "rtext.c",
    old = paste0(
      "char *TextToPascal(const char *text)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if (text != NULL)\n",
      "    {\n",
      "        // Upper case first character\n",
      "        if ((text[0] >= 'a') && (text[0] <= 'z')) buffer[0] = text[0] - 32;\n",
      "        else buffer[0] = text[0];\n",
      "\n",
      "        // Check for next separator to upper case another character\n",
      "        for (int i = 1, j = 1; (i < MAX_TEXT_BUFFER_LENGTH - 1) && (text[j] != '\\0'); i++, j++)\n",
      "        {\n",
      "            if (text[j] != '_') buffer[i] = text[j];\n",
      "            else\n",
      "            {\n",
      "                j++;\n"
    ),
    new = paste0(
      "char *TextToPascal(const char *text)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if ((text != NULL) && (text[0] != '\\0')) // [raylibr]\n",
      "    {\n",
      "        // Upper case first character\n",
      "        if ((text[0] >= 'a') && (text[0] <= 'z')) buffer[0] = text[0] - 32;\n",
      "        else buffer[0] = text[0];\n",
      "\n",
      "        // Check for next separator to upper case another character\n",
      "        for (int i = 1, j = 1; (i < MAX_TEXT_BUFFER_LENGTH - 1) && (text[j] != '\\0'); i++, j++)\n",
      "        {\n",
      "            if (text[j] != '_') buffer[i] = text[j];\n",
      "            else\n",
      "            {\n",
      "                while (text[j] == '_') j++;     // [raylibr]\n",
      "                if (text[j] == '\\0') break;\n"
    )
  ),
  # TextToCamel(): an empty text, or one that ends with an underscore.
  list(
    file = "rtext.c",
    old = paste0(
      "char *TextToCamel(const char *text)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if (text != NULL)\n",
      "    {\n",
      "        // Lower case first character\n",
      "        if ((text[0] >= 'A') && (text[0] <= 'Z')) buffer[0] = text[0] + 32;\n",
      "        else buffer[0] = text[0];\n",
      "\n",
      "        // Check for next separator to upper case another character\n",
      "        for (int i = 1, j = 1; (i < MAX_TEXT_BUFFER_LENGTH - 1) && (text[j] != '\\0'); i++, j++)\n",
      "        {\n",
      "            if (text[j] != '_') buffer[i] = text[j];\n",
      "            else\n",
      "            {\n",
      "                j++;\n"
    ),
    new = paste0(
      "char *TextToCamel(const char *text)\n",
      "{\n",
      "    static char buffer[MAX_TEXT_BUFFER_LENGTH] = { 0 };\n",
      "    memset(buffer, 0, MAX_TEXT_BUFFER_LENGTH);\n",
      "\n",
      "    if ((text != NULL) && (text[0] != '\\0')) // [raylibr]\n",
      "    {\n",
      "        // Lower case first character\n",
      "        if ((text[0] >= 'A') && (text[0] <= 'Z')) buffer[0] = text[0] + 32;\n",
      "        else buffer[0] = text[0];\n",
      "\n",
      "        // Check for next separator to upper case another character\n",
      "        for (int i = 1, j = 1; (i < MAX_TEXT_BUFFER_LENGTH - 1) && (text[j] != '\\0'); i++, j++)\n",
      "        {\n",
      "            if (text[j] != '_') buffer[i] = text[j];\n",
      "            else\n",
      "            {\n",
      "                while (text[j] == '_') j++;     // [raylibr]\n",
      "                if (text[j] == '\\0') break;\n"
    )
  )
)

for (file in unique(vapply(patches, function(p) if (is.null(p$file)) "rcore.c" else p$file, ""))) {
  path <- file.path(args[1], file)
  src <- readChar(path, file.info(path)$size, useBytes = TRUE)
  for (p in patches) {
    if (!identical(if (is.null(p$file)) "rcore.c" else p$file, file)) next
    if (grepl(p$new, src, fixed = TRUE)) next  # Already applied
    pos <- regexpr(p$old, src, fixed = TRUE)
    if (pos == -1L) stop("raylibr: could not apply Raylib patch to ", file, ":\n", p$old)
    src <- paste0(
      substr(src, 1L, pos - 1L), p$new,
      substr(src, pos + attr(pos, "match.length"), nchar(src))
    )
  }
  writeChar(src, path, eos = NULL, useBytes = TRUE)
}
