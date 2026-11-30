# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_color_panel(rectangle(50, 20, 300, 250), "", "royalblue")
})
state$res$color
img
