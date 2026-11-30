# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_color_panel_hsv(rectangle(50, 20, 300, 250), "", c(200.0, 0.6, 0.9))
})
state$res$color_hsv  # hue, saturation, value
img
