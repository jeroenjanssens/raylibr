# examplesIf: has_display()
with_window({
  img <- gen_image_checked(32L, 32L, 8L, 8L, "white", "gray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  img2 <- load_image_from_texture(tex)
  unload_texture(tex)
  unload_image(img2)
})
