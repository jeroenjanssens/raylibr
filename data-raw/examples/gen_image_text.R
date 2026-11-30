# examplesIf: has_display()
with_window({
  img <- gen_image_text(200L, 50L, "Hello!")
  tex <- load_texture_from_image(img)
  unload_image(img)
  out <- raylibr_screenshot(function() draw_texture(tex, 20L, 20L, "white"))
  unload_texture(tex)
  out
})
