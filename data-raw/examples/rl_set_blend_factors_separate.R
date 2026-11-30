# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_set_blend_mode(7L)  # RL_BLEND_CUSTOM_SEPARATE
  rl_set_blend_factors_separate(770L, 771L, 1L, 771L, 32774L, 32774L)
  draw_circle(180L, 150L, 60.0, color_alpha("limegreen", 0.7))
  draw_circle(220L, 150L, 60.0, color_alpha("yellow", 0.7))
  rl_set_blend_mode(0L)  # restore
})
