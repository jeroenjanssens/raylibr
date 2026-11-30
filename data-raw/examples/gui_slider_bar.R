# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_slider_bar(rectangle(100, 50, 300, 30), "Min", "Max", 0.4, 0.0, 1.0)
})
state$res$value
img
