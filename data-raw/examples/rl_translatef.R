# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_push_matrix()
  rl_translatef(130.0, 100.0, 0.0)
  draw_rectangle(-40L, -25L, 80L, 50L, "violet")
  rl_pop_matrix()
})
