img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
image_crop(img, rectangle(25, 25, 100, 50))
img
unload_image(img)
