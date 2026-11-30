# examplesIf: has_display()
with_window({
  img <- gen_image_checked(32L, 32L, 8L, 8L, "white", "lightgray")
  tex <- load_texture_from_image(img)
  unload_image(img)
  set_shapes_texture(tex, rectangle(0, 0, 32, 32))
  out <- raylibr_screenshot(function() draw_rectangle(50L, 50L, 150L, 150L, "white"))
  unload_texture(tex)
  out
})
