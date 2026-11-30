# examplesIf: has_display()
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # This call is guarded and a no-op on unsupported platforms.
  rl_copy_shader_buffer(0L, 0L, 0L, 0L, 0L)
})
