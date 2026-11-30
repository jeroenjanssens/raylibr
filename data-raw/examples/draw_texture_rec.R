# examplesIf: has_display()
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  src <- rectangle(0, 0, 32, 32)
  out <- raylibr_screenshot(function() draw_texture_rec(tex, src, c(50, 50), "white"))
  unload_texture(tex)
  out
})
