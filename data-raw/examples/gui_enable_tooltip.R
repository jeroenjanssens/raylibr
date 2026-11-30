# examplesIf: has_display()
raylibr_screenshot(function() {
  gui_enable_tooltip()
  gui_set_tooltip("Hover tooltip text")
  gui_button(rectangle(50, 50, 200, 40), "Hover me")
  gui_disable_tooltip()
})
