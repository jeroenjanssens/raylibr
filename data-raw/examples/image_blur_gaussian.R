img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
image_blur_gaussian(img, 10L)
img
unload_image(img)
