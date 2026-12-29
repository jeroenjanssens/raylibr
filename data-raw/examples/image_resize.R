img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
image_resize(img, 300L, 100L)
img
unload_image(img)
