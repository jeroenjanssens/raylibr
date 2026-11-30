# examplesIf: has_display()
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  npi <- n_patch_info(rectangle(0, 0, 64, 64), 8L, 8L, 8L, 8L, 0L)  # 0 = 9-patch
  dst <- rectangle(50, 50, 200, 150)
  out <- raylibr_screenshot(function() {
    draw_texture_n_patch(tex, npi, dst, c(0, 0), 0.0, "white")
  })
  unload_texture(tex)
  out
})
