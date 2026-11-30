# examplesIf: has_display()
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "gray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  set_texture_filter(tex, 1L)  # 1 = TEXTURE_FILTER_BILINEAR
  out <- raylibr_screenshot(function() draw_texture_ex(tex, c(50, 50), 0.0, 2.0, "white"))
  unload_texture(tex)
  out
})
