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
  # FileCopy() starts with the result of checking or creating the destination
  # directory, which is 0 on success, and keeps it when the source file can't
  # be read or the copy can't be written. So it reports success for a file it
  # didn't copy. Return -1 then, like FileRemove() and FileRename().
  list(
    old = paste0(
      "            bool saved = SaveFileData(dstPath, srcFileData, srcDataSize);\n",
      "            if (saved) result = 0;\n",
      "        }\n"
    ),
    new = paste0(
      "            bool saved = SaveFileData(dstPath, srcFileData, srcDataSize);\n",
      "            result = saved? 0 : -1; // [raylibr]\n",
      "        }\n",
      "        else result = -1; // Source file could not be read [raylibr]\n"
    )
  ),
  # ImageResizeNN() rounds the scale up, so when it makes a small image much
  # larger, or the image is 32768 pixels wide or high, it reads outside the
  # image. Compute the source pixel exactly.
  list(
    file = "rtextures.c",
    old = paste0(
      "            x2 = ((x*xRatio) >> 16);\n",
      "            y2 = ((y*yRatio) >> 16);\n"
    ),
    new = paste0(
      "            x2 = (int)((long long)x*image->width/newWidth);    // [raylibr]\n",
      "            y2 = (int)((long long)y*image->height/newHeight);  // [raylibr]\n"
    )
  ),
  list(
    file = "rtextures.c",
    old = paste0(
      "    // EDIT: added +1 to account for an early rounding problem\n",
      "    int xRatio = ((image->width << 16)/newWidth) + 1;\n",
      "    int yRatio = ((image->height << 16)/newHeight) + 1;\n",
      "\n"
    ),
    new = "    // The source pixels are computed exactly below [raylibr]\n"
  ),
  # ImageTextEx() resizes the image of the text to a width of 0 if the text is
  # narrow and the font size small: a division by zero.
  list(
    file = "rtextures.c",
    old = "void ImageResize(Image *image, int newWidth, int newHeight)\n{\n",
    new = paste0(
      "void ImageResize(Image *image, int newWidth, int newHeight)\n{\n",
      "    if (newWidth < 1) newWidth = 1;    // [raylibr]\n",
      "    if (newHeight < 1) newHeight = 1;  // [raylibr]\n"
    )
  ),
  list(
    file = "rtextures.c",
    old = "void ImageResizeNN(Image *image, int newWidth, int newHeight)\n{\n",
    new = paste0(
      "void ImageResizeNN(Image *image, int newWidth, int newHeight)\n{\n",
      "    if (newWidth < 1) newWidth = 1;    // [raylibr]\n",
      "    if (newHeight < 1) newHeight = 1;  // [raylibr]\n"
    )
  ),
  # Without an audio device, music streams get no stream buffer, but
  # IsMusicValid() doesn't check the buffer, and SeekMusicStream() dereferences
  # it, which crashes R. Return early instead, like the other audio functions
  # do.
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
  # GLFW unloads libGL in glfwTerminate(), which CloseWindow() calls, and
  # loads it again in the next InitWindow(). With Mesa, after 200 of these
  # cycles in one process glXGetFBConfigs() returns nothing, so no window
  # can be opened anymore (e.g. when running all examples in R CMD check on
  # Linux). Keep libGL loaded; the next glfwInit() reuses it.
  list(
    file = "external/glfw/src/glx_context.c",
    old = paste0(
      "    _glfwPlatformFreeModule(_glfw.glx.handle);\n",
      "    _glfw.glx.handle = NULL;\n"
    ),
    new = paste0(
      "    // Keep libGL loaded: unloading and reloading it in every glfwTerminate()\n",
      "    // and glfwInit() makes GLX fail after 200 windows with Mesa [raylibr]\n",
      "    _glfw.glx.handle = NULL;\n"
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
