# examplesIf: has_display()
with_window({
  img <- gen_image_color(64L, 64L, "red")
  tex <- load_texture_from_image(img)
  unload_image(img)
  rl_unload_texture(tex$id)
})
