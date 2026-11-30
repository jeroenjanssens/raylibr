# examplesIf: has_display()
with_window({
  # Compute shaders require OpenGL 4.3 (not available on macOS).
  # Passing cs_id=0L is a no-op on unsupported platforms.
  prog_id <- rl_load_shader_program_compute(0L)
  if (prog_id > 0L) rl_unload_shader_program(prog_id)
  prog_id
})
