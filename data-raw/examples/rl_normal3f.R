# examplesIf: has_display()
raylibr_screenshot_3d(function() {
  rl_begin(4L)  # RL_TRIANGLES
  rl_normal3f(0.0, 0.0, 1.0)
  rl_color4ub(200L, 100L, 50L, 255L)
  rl_vertex3f(-1.0, -1.0, 0.0)
  rl_vertex3f( 1.0, -1.0, 0.0)
  rl_vertex3f( 0.0,  1.0, 0.0)
  rl_end()
})
