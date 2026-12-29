img <- gen_image_color(200L, 200L, "white")
image_draw_rectangle_gradient_ex(img, rectangle(50, 50, 100, 80), "tomato", "gold", "steelblue", "white")
img
unload_image(img)
