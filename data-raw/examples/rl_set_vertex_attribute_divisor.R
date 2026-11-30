# examplesIf: has_display()
with_window({
  vao <- rl_load_vertex_array()
  rl_enable_vertex_array(vao)
  rl_set_vertex_attribute_divisor(1L, 1L)  # attribute 1 advances per instance
  rl_set_vertex_attribute_divisor(1L, 0L)  # restore to per-vertex
  rl_disable_vertex_array()
  rl_unload_vertex_array(vao)
})
