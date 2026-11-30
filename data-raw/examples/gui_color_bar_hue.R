# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_color_bar_hue(rectangle(50, 50, 30, 300), "", 180.0)
})
state$res$value  # hue angle in [0, 360]
img
