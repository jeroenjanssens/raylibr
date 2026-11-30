# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_message_box(
    rectangle(100, 100, 400, 200), "Confirm",
    "Are you sure you want to continue?", "Yes;No", 0L
  )
})
state$res$btn_active
img
