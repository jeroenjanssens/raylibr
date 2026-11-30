# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_toggle(rectangle(50, 50, 120, 35), "Active", TRUE)
})
state$res$active  # current toggle state
img
