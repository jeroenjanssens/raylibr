# examplesIf: has_display()
cam <- camera_3d(c(4, 4, 4))
with_window({
  tex <- load_texture_from_image(gen_image_checked(32L, 32L, 4L, 4L, "orange", "white"))
  img <- raylibr_screenshot_3d(function() {
    draw_billboard(cam, tex, c(0, 1, 0), 1.0, "white")
  })
  unload_texture(tex)
  img
})
