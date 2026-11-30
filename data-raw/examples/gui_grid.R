# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_grid(rectangle(20, 20, 400, 300), "", 30.0, 3L, c(0, 0))
})
state$res$mouse_cell  # grid cell under the mouse pointer
img
