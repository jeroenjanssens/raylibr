# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_tab_bar(rectangle(20, 20, 500, 35), "Overview;Details;Settings", 0L, 0L)
})
state$res$active  # index of active tab
img
