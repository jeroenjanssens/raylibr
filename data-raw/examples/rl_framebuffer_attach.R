# examplesIf: has_display()
with_window({
  fbo <- rl_load_framebuffer()
  tex_id <- rl_load_texture_depth(128L, 128L, FALSE)
  rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth attach, texture2D, mip 0
  rl_unload_texture(tex_id)
  rl_unload_framebuffer(fbo)
})
