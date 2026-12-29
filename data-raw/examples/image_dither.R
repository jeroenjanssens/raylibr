img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
image_dither(img, 4L, 4L, 4L, 4L)
img
unload_image(img)
