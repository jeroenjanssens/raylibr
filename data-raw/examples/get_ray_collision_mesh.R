# examplesIf: has_display()
with_window({
  mesh <- gen_mesh_sphere(0.5, 8L, 8L)
  r <- ray(c(0, 0, -5), c(0, 0, 1))
  col <- get_ray_collision_mesh(r, mesh, matrix_identity())
  col$hit
  unload_mesh(mesh)
})
