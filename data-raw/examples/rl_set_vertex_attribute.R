# examplesIf: has_display()
with_window({
  vao <- rl_load_vertex_array()
  rl_enable_vertex_array(vao)
  # Describe attribute 0: 3 floats, not normalized, stride 12 bytes, offset 0
  rl_set_vertex_attribute(0L, 3L, 5126L, FALSE, 12L, 0L)  # GL_FLOAT = 5126
  rl_disable_vertex_array()
  rl_unload_vertex_array(vao)
})
