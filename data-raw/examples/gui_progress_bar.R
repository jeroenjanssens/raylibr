# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_progress_bar(rectangle(100, 50, 300, 30), "0%", "100%", 0.65, 0.0, 1.0)
})
state$res$value
img
