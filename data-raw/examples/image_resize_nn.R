img <- gen_image_checked(4L, 4L, 1L, 1L, "steelblue", "gold")
image_resize_nn(img, 200L, 200L)
img
unload_image(img)
