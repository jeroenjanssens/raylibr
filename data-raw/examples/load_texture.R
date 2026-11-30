# examplesIf: has_display()
img <- gen_image_checked(64L, 64L, 8L, 8L, "white", "lightgray")
png_file <- tempfile(fileext = ".png")
export_image(img, png_file)
unload_image(img)
with_window({
  tex <- load_texture(png_file)
  out <- raylibr_screenshot(function() draw_texture(tex, 50L, 50L, "white"))
  unload_texture(tex)
  out
})
unlink(png_file)
