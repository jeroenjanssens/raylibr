# examplesIf: has_display()
with_window({
  # A sprite font with the letters A to Z (see load_font_from_image())
  sheet <- raylibr_screenshot(function() {
    clear_background("magenta")
    for (i in 1:26) {
      x <- 4L + (i - 1L) * 22L
      draw_rectangle(x, 4L, 18L, 24L, "black")
      draw_text(LETTERS[i], x + 3L, 6L, 20L, "yellow")
    }
  })
  font <- load_font_from_image(sheet, "magenta", 65L)
  # Write the font as C code, to embed it in a C program
  header <- tempfile(fileext = ".h")
  export_font_as_code(font, header)
  code <- readLines(header)
  unload_font(font)
  unload_image(sheet)
  unlink(header)
  head(code, 12)
})
