# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_sphere(0.5, 8L, 8L)
  model <- load_model_from_mesh(mesh)
  bb <- get_model_bounding_box(model)
  unload_model(model)
  bb
})
