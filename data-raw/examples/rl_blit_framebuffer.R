# examplesIf: has_display()
with_window({
  # Blit from default framebuffer (0) to itself - a no-op demonstration
  rl_bind_framebuffer(36008L, 0L)  # GL_READ_FRAMEBUFFER = 36008
  rl_bind_framebuffer(36009L, 0L)  # GL_DRAW_FRAMEBUFFER = 36009
  rl_blit_framebuffer(0L, 0L, 128L, 128L, 0L, 0L, 128L, 128L, 16384L)  # GL_COLOR_BUFFER_BIT
  rl_bind_framebuffer(36160L, 0L)  # GL_FRAMEBUFFER - restore
})
