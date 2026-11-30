# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_sphere(0.5, 8L, 8L)
  # load_model_from_mesh transfers mesh ownership to the model;
  # call unload_model() only — not unload_mesh() — to avoid a double-free.
  model <- load_model_from_mesh(mesh)
  is_model_valid(model)
  unload_model(model)
})
