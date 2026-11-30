# examplesIf: has_display()
with_window({
  heightmap <- gen_image_perlin_noise(64L, 64L, 0L, 0L, 4.0)
  mesh <- gen_mesh_heightmap(heightmap, c(16, 4, 16))
  unload_image(heightmap)
  bb <- get_mesh_bounding_box(mesh)
  unload_mesh(mesh)
  bb
})
