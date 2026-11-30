# examplesIf: has_display()
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "coral", "white")
  tex <- load_texture_from_image(img)
  unload_image(img)
  out <- raylibr_screenshot(function() draw_texture_ex(tex, c(100, 50), 30.0, 1.5, "white"))
  unload_texture(tex)
  out
})
