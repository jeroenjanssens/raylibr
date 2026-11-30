# examplesIf: has_display()
with_window({
  # VBOs are typically managed by raylib internally;
  # here we show the bind/unbind pattern with buffer ID 0 (no-op).
  rl_enable_vertex_buffer(0L)
  rl_disable_vertex_buffer()
})
