# examplesIf: has_display()
with_window({
  vao <- rl_load_vertex_array()
  if (vao > 0L) {
    rl_enable_vertex_array(vao)
    rl_draw_vertex_array_instanced(0L, 0L, 1L)  # 0 vertices, 1 instance
    rl_disable_vertex_array()
    rl_unload_vertex_array(vao)
  }
})
