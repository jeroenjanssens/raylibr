# examplesIf: has_display()
cam <- camera_3d(c(4, 4, 4))
with_window({
  tex <- load_texture_from_image(gen_image_checked(32L, 32L, 4L, 4L, "blue", "white"))
  src <- rectangle(0, 0, 32, 32)
  img <- raylibr_screenshot_3d(function() {
    draw_billboard_rec(cam, tex, src, c(0, 1, 0), c(1.0, 1.0), "white")
  })
  unload_texture(tex)
  img
})
