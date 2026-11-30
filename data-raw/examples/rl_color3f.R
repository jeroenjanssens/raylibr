# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color3f(0.2, 0.8, 0.5)
  rl_vertex2f(200.0, 50.0)
  rl_vertex2f(100.0, 220.0)
  rl_vertex2f(300.0, 220.0)
  rl_end()
})
