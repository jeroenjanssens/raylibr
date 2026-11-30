# examplesIf: has_display()
with_window({
  old <- rl_get_framebuffer_height()
  rl_set_framebuffer_height(600L)
  rl_set_framebuffer_height(old)
})
