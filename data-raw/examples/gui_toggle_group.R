# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_toggle_group(rectangle(50, 50, 100, 35), "One;Two;Three", 0L)
})
state$res$active  # index of selected item
img
