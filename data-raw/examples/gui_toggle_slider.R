# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_toggle_slider(rectangle(50, 50, 300, 35), "Low;Mid;High", 1L)
})
state$res$active  # index of active segment
img
