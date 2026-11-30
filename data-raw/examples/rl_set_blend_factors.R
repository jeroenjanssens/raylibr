# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_set_blend_mode(6L)  # RL_BLEND_CUSTOM
  rl_set_blend_factors(770L, 771L, 32774L)  # GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA, GL_FUNC_ADD
  draw_circle(180L, 150L, 60.0, color_alpha("red", 0.7))
  draw_circle(220L, 150L, 60.0, color_alpha("blue", 0.7))
  rl_set_blend_mode(0L)  # restore
})
