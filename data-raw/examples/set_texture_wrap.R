# examplesIf: has_display()
with_window({
  img <- gen_image_checked(32L, 32L, 8L, 8L, "white", "lightgray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  set_texture_wrap(tex, 0L)  # 0 = TEXTURE_WRAP_REPEAT
  out <- raylibr_screenshot(function() draw_texture_ex(tex, c(50, 50), 0.0, 3.0, "white"))
  unload_texture(tex)
  out
})
