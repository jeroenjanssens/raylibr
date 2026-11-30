# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_torus(0.3, 1.0, 8L, 8L)
  get_mesh_bounding_box(mesh)
  unload_mesh(mesh)
})
