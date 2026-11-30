# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_plane(2.0, 2.0, 2L, 2L)
  tmp <- tempfile(fileext = ".h")
  export_mesh_as_code(mesh, tmp)
  file.exists(tmp)
  unlink(tmp)
  unload_mesh(mesh)
})
