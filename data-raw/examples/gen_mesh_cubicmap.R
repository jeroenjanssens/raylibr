# examplesIf: has_display()
with_window({
  map <- gen_image_checked(8L, 8L, 1L, 1L, "white", "black")
  mesh <- gen_mesh_cubicmap(map, c(1, 1, 1))
  unload_image(map)
  bb <- get_mesh_bounding_box(mesh)
  unload_mesh(mesh)
  bb
})
