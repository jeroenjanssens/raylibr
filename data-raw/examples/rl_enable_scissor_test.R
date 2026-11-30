# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_enable_scissor_test()
  rl_scissor(80L, 80L, 240L, 140L)
  draw_rectangle(0L, 0L, 400L, 300L, "gold")
  rl_disable_scissor_test()
})
