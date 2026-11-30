# examplesIf: has_display()
with_window({
  rl_enable_stereo_render()
  right_proj <- matrix_identity()
  left_proj  <- matrix_identity()
  rl_set_matrix_projection_stereo(right_proj, left_proj)
  rl_disable_stereo_render()
})
