# examplesIf: has_display()
# A sprite font image: glyphs on a key colour (magenta), with the same gap
# between glyphs as around them. Here: the letters A to Z, so the first
# codepoint is 65 ("A")
with_window({
  sheet <- raylibr_screenshot(function() {
    clear_background("magenta")
    for (i in 1:26) {
      x <- 4L + (i - 1L) * 22L
      draw_rectangle(x, 4L, 18L, 24L, "black")
      draw_text(LETTERS[i], x + 3L, 6L, 20L, "yellow")
    }
  })
  font <- load_font_from_image(sheet, "magenta", 65L)
  img <- raylibr_screenshot(function() draw_text_ex(font, "HELLO", c(40, 40), 48, 4, "white"))
  unload_font(font)
  unload_image(sheet)
  img
})
