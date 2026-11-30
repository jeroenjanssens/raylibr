# examplesIf: has_display()
raylibr_screenshot(function() {
  gui_enable_tooltip()
  gui_set_tooltip("This button does something useful")
  gui_button(rectangle(50, 50, 200, 40), "Hover for tip")
  gui_disable_tooltip()
})
