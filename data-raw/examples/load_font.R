# examplesIf: has_display()
# load_font() also loads image files as sprite fonts: glyphs on a magenta
# background, with the same gap between glyphs as around them, starting
# with the space character
chars <- intToUtf8(32:126, multiple = TRUE)
with_window({
  sheet <- raylibr_screenshot(function() {
    clear_background("magenta")
    for (i in seq_along(chars)) {
      x <- 4L + ((i - 1L) %% 25L) * 22L
      y <- 4L + ((i - 1L) %/% 25L) * 28L
      draw_rectangle(x, y, 18L, 24L, "black")
      draw_text(chars[i], x + 3L, y + 2L, 20L, "yellow")
    }
  })
  font_file <- tempfile(fileext = ".png")
  export_image(sheet, font_file)
  font <- load_font(font_file)
  img <- raylibr_screenshot(function() {
    draw_text_ex(font, "Hello, sprite font!", c(20, 200), 28, 0, "white")
  })
  unload_font(font)
  unload_image(sheet)
  unlink(font_file)
  img
})
