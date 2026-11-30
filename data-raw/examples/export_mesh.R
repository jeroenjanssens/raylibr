# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_cube(1.0, 1.0, 1.0)
  tmp <- tempfile(fileext = ".obj")
  export_mesh(mesh, tmp)
  file.exists(tmp)
  unlink(tmp)
  unload_mesh(mesh)
})
