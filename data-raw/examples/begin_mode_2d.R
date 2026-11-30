# examplesIf: has_display()
cam <- camera_2d(c(320, 240), c(0, 0), zoom = 2.0)
raylibr_screenshot(function() {
  begin_mode_2d(cam)
  draw_circle(0L, 0L, 20.0, "coral")
  draw_rectangle(-15L, 60L, 30L, 30L, "steelblue")
  end_mode_2d()
})
