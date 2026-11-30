# examplesIf: has_display()
with_window({
  old <- rl_get_framebuffer_width()
  rl_set_framebuffer_width(800L)
  rl_set_framebuffer_width(old)
})
