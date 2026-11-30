# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_color_picker(rectangle(50, 20, 200, 200), "", "steelblue")
})
state$res$color
img
