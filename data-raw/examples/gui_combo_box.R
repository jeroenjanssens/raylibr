# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_combo_box(rectangle(50, 50, 200, 35), "Option A;Option B;Option C", 0L)
})
state$res$active  # index of selected item
img
