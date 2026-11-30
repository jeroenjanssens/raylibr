# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_sphere(0.5, 16L, 16L)
  get_mesh_bounding_box(mesh)
  unload_mesh(mesh)
})
