# examplesIf: has_display()
with_window({
  img <- gen_image_color(32L, 32L, "blue")
  tex <- load_texture_from_image(img)
  unload_image(img)
  rl_enable_texture(tex$id)
  rl_disable_texture()
  unload_texture(tex)
})
