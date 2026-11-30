# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_slider(rectangle(100, 50, 300, 30), "0", "100", 60.0, 0.0, 100.0)
})
state$res$value
img
