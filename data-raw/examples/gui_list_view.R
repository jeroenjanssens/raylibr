# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_list_view(
    rectangle(50, 20, 250, 200), "Apple;Banana;Cherry;Date;Elderberry", 0L, 1L
  )
})
state$res$active  # index of selected item
img
