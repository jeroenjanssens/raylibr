img <- gen_image_color(200, 200, "blue")
new <- image_copy(img)
new
unload_image(new)
unload_image(img)
