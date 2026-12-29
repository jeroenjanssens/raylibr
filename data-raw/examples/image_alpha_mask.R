img <- gen_image_gradient_linear(200L, 200L, 45L, "steelblue", "gold")
mask <- gen_image_gradient_radial(200L, 200L, 0, "white", "black")
image_alpha_mask(img, mask)
unload_image(mask)
img
unload_image(img)
