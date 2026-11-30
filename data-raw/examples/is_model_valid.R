# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
  model <- load_model_from_mesh(mesh)
  is_model_valid(model)
  unload_model(model)
})
