# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_value_box(rectangle(50, 50, 180, 35), "Score:", 42L, 0L, 999L, FALSE)
})
state$res$value
img
