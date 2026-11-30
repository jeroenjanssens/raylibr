# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_color_bar_alpha(rectangle(50, 50, 400, 30), "", 0.75)
})
state$res$alpha
img
