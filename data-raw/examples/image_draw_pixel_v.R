img <- gen_image_color(200L, 200L, "white")
image_draw_pixel_v(img, c(100, 100), "red")
img
unload_image(img)
