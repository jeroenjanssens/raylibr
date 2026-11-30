# examplesIf: has_display()
rgs <- tempfile(fileext = ".rgs")
writeLines(c(
  "# raygui style",
  "p 0 1 0x2f7486ff",
  "p 0 2 0xffffffff"
), rgs)
gui_load_style(rgs)
unlink(rgs)
img <- raylibr_screenshot(function() {
  gui_button(rectangle(50, 50, 200, 40), "Styled button")
  gui_label(rectangle(50, 120, 300, 30), "Custom style applied")
})
gui_load_style_default()
img
