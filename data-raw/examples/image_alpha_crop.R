img <- gen_image_gradient_radial(200L, 200L, 0.2, "tomato", color(0, 0, 0, 0))
image_alpha_crop(img, 0.5)
img
unload_image(img)
