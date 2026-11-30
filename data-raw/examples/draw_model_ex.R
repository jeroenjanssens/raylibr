# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
  model <- load_model_from_mesh(mesh)
  img <- raylibr_screenshot_3d(function() {
    draw_model_ex(model, c(0, 0, 0),
      rotation_axis = c(0, 1, 0), rotation_angle = 45.0,
      scale = c(1, 1, 1), tint = "white")
  })
  unload_model(model)
  img
})
