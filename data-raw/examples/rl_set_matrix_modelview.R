# examplesIf: has_display()
with_window({
  saved <- rl_get_matrix_modelview()
  rl_set_matrix_modelview(matrix_identity())
  rl_set_matrix_modelview(saved)
})
