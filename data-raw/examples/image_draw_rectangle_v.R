img <- gen_image_color(200L, 200L, "white")
image_draw_rectangle_v(img, c(50, 50), c(100, 80), "tomato")
img
unload_image(img)
