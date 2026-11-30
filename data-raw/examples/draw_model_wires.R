# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_sphere(0.5, 8L, 8L)
  model <- load_model_from_mesh(mesh)
  img <- raylibr_screenshot_3d(function() {
    draw_model_wires(model, c(0, 0, 0), 1.0, "green")
  })
  unload_model(model)
  img
})
