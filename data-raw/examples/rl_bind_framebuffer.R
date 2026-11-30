# examplesIf: has_display()
with_window({
  fbo <- rl_load_framebuffer()
  rl_bind_framebuffer(36160L, fbo)  # GL_FRAMEBUFFER = 36160
  rl_bind_framebuffer(36160L, 0L)   # restore default framebuffer
  rl_unload_framebuffer(fbo)
})
