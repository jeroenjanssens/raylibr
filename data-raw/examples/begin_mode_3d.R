# examplesIf: has_display()
cam <- camera_3d(c(4, 4, 4))
raylibr_screenshot(function() {
  begin_mode_3d(cam)
  draw_grid(10L, 1.0)
  draw_sphere(c(0, 1, 0), 0.5, "red")
  end_mode_3d()
})
