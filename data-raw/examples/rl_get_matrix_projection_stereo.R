# examplesIf: has_display()
with_window({
  rl_enable_stereo_render()
  proj <- rl_get_matrix_projection_stereo(0L)  # left eye
  rl_disable_stereo_render()
  proj
})
