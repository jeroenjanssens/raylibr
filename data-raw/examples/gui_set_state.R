# examplesIf: has_display()
raylibr_screenshot(function() {
  gui_set_state(gui_state$disabled)
  gui_button(rectangle(50, 50, 200, 40), "Disabled state")
  gui_set_state(gui_state$normal)
  gui_button(rectangle(50, 120, 200, 40), "Normal state")
})
