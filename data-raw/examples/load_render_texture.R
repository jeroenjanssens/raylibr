# examplesIf: has_display()
with_window({
  rt <- load_render_texture(320L, 240L)
  id <- rt$id
  unload_render_texture(rt)
  id
})
