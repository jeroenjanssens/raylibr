# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_cube(2.0, 1.0, 0.5)
  bb <- get_mesh_bounding_box(mesh)
  unload_mesh(mesh)
  bb
})
