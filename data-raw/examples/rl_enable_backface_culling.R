# examplesIf: has_display()
raylibr_screenshot_3d(function() {
  rl_enable_backface_culling()
  draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "orange")
  rl_disable_backface_culling()
})
