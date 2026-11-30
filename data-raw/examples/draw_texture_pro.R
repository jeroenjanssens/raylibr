# examplesIf: has_display()
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  src <- rectangle(0, 0, 64, 64)
  dst <- rectangle(100, 100, 128, 128)
  out <- raylibr_screenshot(function() {
    draw_texture_pro(tex, src, dst, c(0, 0), 15.0, "white")
  })
  unload_texture(tex)
  out
})
