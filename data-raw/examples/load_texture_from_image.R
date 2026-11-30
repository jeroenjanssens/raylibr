# examplesIf: has_display()
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "steelblue", "white")
  tex <- load_texture_from_image(img)
  unload_image(img)
  out <- raylibr_screenshot(function() draw_texture(tex, 50L, 50L, "white"))
  unload_texture(tex)
  out
})
