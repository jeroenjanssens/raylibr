# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_cylinder(0.5, 2.0, 12L)
  get_mesh_bounding_box(mesh)
  unload_mesh(mesh)
})
