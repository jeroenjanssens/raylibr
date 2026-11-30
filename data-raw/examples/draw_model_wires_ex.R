# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_torus(0.3, 0.8, 8L, 8L)
  model <- load_model_from_mesh(mesh)
  img <- raylibr_screenshot_3d(function() {
    draw_model_wires_ex(model, c(0, 0, 0),
      rotation_axis = c(1, 0, 0), rotation_angle = 30.0,
      scale = c(1, 1, 1), tint = "gold")
  })
  unload_model(model)
  img
})
