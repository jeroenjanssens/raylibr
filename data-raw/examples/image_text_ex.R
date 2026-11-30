# examplesIf: has_display()
with_window({
  img <- image_text_ex(get_font_default(), "Hello!", 24.0, 1.0, "darkblue")
  tex <- load_texture_from_image(img)
  unload_image(img)
  out <- raylibr_screenshot(function() draw_texture(tex, 20L, 20L, "white"))
  unload_texture(tex)
  out
})
