# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_window_box(rectangle(50, 20, 500, 400), "My Window")
})
state$res  # 1 when the close button is clicked
img
