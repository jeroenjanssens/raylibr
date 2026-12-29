# examplesIf: has_display()
with_window({
  rt <- load_render_texture_ex(320L, 240L, 7L)  # format 7 = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
  format <- rt$texture$format
  unload_render_texture(rt)
  format
})
