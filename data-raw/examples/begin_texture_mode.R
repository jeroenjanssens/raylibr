# examplesIf: has_display()
with_window({
  rt <- load_render_texture(200L, 150L)
  begin_texture_mode(rt)
  clear_background("navy")
  draw_circle(100L, 75L, 50.0, "gold")
  end_texture_mode()
  out <- raylibr_screenshot(function() draw_texture(rt$texture, 0L, 0L, "white"))
  unload_render_texture(rt)
  out
})
