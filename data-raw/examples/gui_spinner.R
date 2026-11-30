# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_spinner(rectangle(50, 50, 180, 35), "Count:", 5L, 0L, 100L, FALSE)
})
state$res$value
img
