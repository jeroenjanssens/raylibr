# examplesIf: has_display()
with_window({
  id <- rl_get_texture_id_default()
  rl_set_texture(id)
  rl_set_texture(0L)  # reset to no texture
})
