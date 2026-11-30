# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_dropdown_box(rectangle(50, 50, 200, 35), "Red;Green;Blue", 1L, FALSE)
})
state$res$active  # index of selected item
img
