# examplesIf: has_display()
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # Binding buffer ID 0 at index 0 is a no-op on unsupported platforms.
  rl_bind_shader_buffer(0L, 0L)
})
