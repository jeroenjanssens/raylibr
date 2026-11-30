# examplesIf: has_display()
cam <- camera_3d(c(4, 4, 4))
with_window({
  tex <- load_texture_from_image(gen_image_checked(32L, 32L, 4L, 4L, "green", "white"))
  src <- rectangle(0, 0, 32, 32)
  img <- raylibr_screenshot_3d(function() {
    draw_billboard_pro(cam, tex, src,
      position = c(0, 1, 0), up = c(0, 1, 0),
      size = c(1.0, 1.0), origin = c(0.0, 0.0),
      rotation = 0.0, tint = "white")
  })
  unload_texture(tex)
  img
})
