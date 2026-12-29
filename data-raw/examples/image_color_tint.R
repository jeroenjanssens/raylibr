img <- gen_image_checked(200L, 200L, 50L, 50L, "steelblue", "gold")
image_color_tint(img, "tomato")
img
unload_image(img)
