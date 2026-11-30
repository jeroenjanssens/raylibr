# examplesIf: has_display()
with_window({
  rl_matrix_mode(5889L)  # RL_PROJECTION
  rl_load_identity()
  rl_frustum(-1.0, 1.0, -0.75, 0.75, 0.1, 100.0)
  rl_matrix_mode(5888L)  # RL_MODELVIEW
  rl_load_identity()
})
