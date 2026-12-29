img <- gen_image_color(200L, 200L, "white")
image_draw_circle_gradient(img, c(100, 100), 80, "gold", "tomato")
img
unload_image(img)
