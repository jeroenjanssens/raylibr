# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_push_matrix()
  rl_translatef(200.0, 150.0, 0.0)
  rl_rotatef(45.0, 0.0, 0.0, 1.0)
  draw_rectangle(-60L, -20L, 120L, 40L, "limegreen")
  rl_pop_matrix()
})
