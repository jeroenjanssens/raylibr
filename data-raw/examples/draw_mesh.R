# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_sphere(0.5, 8L, 8L)
  mat <- load_material_default()
  img <- raylibr_screenshot_3d(function() {
    draw_mesh(mesh, mat, matrix_identity())
  })
  unload_material(mat)
  unload_mesh(mesh)
  img
})
