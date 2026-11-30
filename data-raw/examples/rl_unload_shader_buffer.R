# examplesIf: has_display()
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # Unloading buffer ID 0 is a no-op in OpenGL.
  rl_unload_shader_buffer(0L)
})
