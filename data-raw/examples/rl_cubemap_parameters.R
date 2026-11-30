# examplesIf: has_display()
with_window({
  id <- rl_get_texture_id_default()
  rl_cubemap_parameters(id, 0x2800L, 0x2601L)  # GL_TEXTURE_MAG_FILTER = LINEAR
})
