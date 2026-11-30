# examplesIf: has_display()
with_window({
  rl_enable_stereo_render()
  offset <- rl_get_matrix_view_offset_stereo(1L)  # right eye
  rl_disable_stereo_render()
  offset
})
