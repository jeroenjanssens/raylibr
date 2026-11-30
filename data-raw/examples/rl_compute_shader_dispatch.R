# examplesIf: has_display()
with_window({
  # Compute shaders require OpenGL 4.3 (not available on macOS).
  # This call is a no-op on unsupported platforms.
  rl_compute_shader_dispatch(1L, 1L, 1L)
})
