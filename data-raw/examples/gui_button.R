# examplesIf: has_display()
state <- new.env()
img <- raylibr_screenshot(function() {
  state$res <- gui_button(rectangle(50, 50, 200, 40), "Click Me")
})
state$res  # 0 normally; 1 when clicked
img
