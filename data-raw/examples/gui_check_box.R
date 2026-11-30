# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_check_box(rectangle(50, 50, 20, 20), "Enable feature", TRUE)
})
state$res$checked  # current checked state
img
