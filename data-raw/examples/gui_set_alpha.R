# examplesIf: has_display()
raylibr_screenshot(function() {
  gui_set_alpha(0.4)
  gui_button(rectangle(50, 50, 200, 40), "Faded out")
  gui_set_alpha(1)
  gui_button(rectangle(50, 120, 200, 40), "Full opacity")
})
