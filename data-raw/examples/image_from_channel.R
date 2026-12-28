img <- gen_image_color(200, 200, "blue")
new <- image_from_channel(img, 0L)
new
unload_image(new)
unload_image(img)
