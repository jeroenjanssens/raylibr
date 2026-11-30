# examplesIf: has_display()
with_window({
  rt <- load_render_texture(100L, 100L)
  valid <- is_render_texture_valid(rt)
  unload_render_texture(rt)
  valid
})
