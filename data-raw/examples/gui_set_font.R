# examplesIf: has_display()
with_window({
  font <- get_font_default()
  gui_set_font(font)
  img <- raylibr_screenshot(function() {
    gui_label(rectangle(50, 50, 400, 40), "Text rendered with custom font")
    gui_button(rectangle(50, 120, 200, 40), "Button")
  })
  gui_set_font(get_font_default())
  img
})
