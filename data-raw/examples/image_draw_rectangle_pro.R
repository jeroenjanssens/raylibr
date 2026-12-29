img <- gen_image_color(200L, 200L, "white")
image_draw_rectangle_pro(img, rectangle(50, 60, 100, 80), c(50, 40), 30, "tomato")
img
unload_image(img)
