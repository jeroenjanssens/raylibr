# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
  model <- load_model_from_mesh(mesh)
  img <- raylibr_screenshot_3d(function() {
    draw_model(model, c(0, 0, 0), 1.0, "white")
  })
  unload_model(model)
  img
})
