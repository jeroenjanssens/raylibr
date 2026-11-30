# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color4ub(50L, 150L, 255L, 255L)
  rl_vertex2i(200L, 50L)
  rl_vertex2i(100L, 200L)
  rl_vertex2i(300L, 200L)
  rl_end()
})
