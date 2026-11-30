# examplesIf: has_display()
with_window({
  img <- gen_image_color(64L, 64L, "gold")
  tex <- load_texture_from_image(img)
  unload_image(img)
  out <- raylibr_screenshot(function() draw_texture_v(tex, c(50, 50), "white"))
  unload_texture(tex)
  out
})
