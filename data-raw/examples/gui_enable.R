# examplesIf: has_display()
raylibr_screenshot(function() {
  gui_disable()
  gui_button(rectangle(50, 50, 200, 40), "Disabled button")
  gui_enable()
  gui_button(rectangle(50, 120, 200, 40), "Enabled button")
})
