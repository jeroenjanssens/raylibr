# examplesIf: has_display()
raylibr_screenshot_3d(function() {
  rl_enable_depth_test()
  draw_cube(c(0, 0, 0), 1.5, 1.5, 1.5, "red")
  draw_cube(c(0.5, 0.5, 0.5), 1.5, 1.5, 1.5, "blue")
  rl_disable_depth_test()
})
