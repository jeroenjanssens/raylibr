# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color4ub(255L, 100L, 50L, 255L)
  rl_vertex2f(200.0, 50.0)
  rl_vertex2f(100.0, 200.0)
  rl_vertex2f(300.0, 200.0)
  rl_end()
})
