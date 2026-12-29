img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
image_resize_canvas(img, 300L, 300L, 50L, 50L, "gray")
img
unload_image(img)
