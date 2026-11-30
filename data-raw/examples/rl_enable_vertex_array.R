# examplesIf: has_display()
with_window({
  vao <- rl_load_vertex_array()
  bound <- rl_enable_vertex_array(vao)
  rl_disable_vertex_array()
  rl_unload_vertex_array(vao)
  bound
})
