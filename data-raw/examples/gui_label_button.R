# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_label_button(rectangle(50, 50, 200, 30), "Click this link")
})
state$res
img
