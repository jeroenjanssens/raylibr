# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_color_picker_hsv(rectangle(50, 20, 200, 200), "", c(210.0, 0.7, 0.8))
})
state$res$color_hsv  # hue, saturation, value
img
