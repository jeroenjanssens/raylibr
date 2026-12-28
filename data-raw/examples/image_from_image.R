img <- gen_image_color(200, 200, "blue")
new <- image_from_image(img, rectangle(10, 10, 100, 50))
new
unload_image(new)
unload_image(img)
