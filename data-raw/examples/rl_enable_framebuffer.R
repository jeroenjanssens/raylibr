# examplesIf: has_display()
with_window({
  fbo <- rl_load_framebuffer()
  rl_enable_framebuffer(fbo)
  rl_disable_framebuffer()
  rl_unload_framebuffer(fbo)
})
