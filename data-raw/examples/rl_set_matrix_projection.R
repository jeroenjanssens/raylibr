# examplesIf: has_display()
with_window({
  saved <- rl_get_matrix_projection()
  ortho <- matrix_ortho(0.0, 400.0, 300.0, 0.0, -1.0, 1.0)
  rl_set_matrix_projection(ortho)
  rl_set_matrix_projection(saved)
})
