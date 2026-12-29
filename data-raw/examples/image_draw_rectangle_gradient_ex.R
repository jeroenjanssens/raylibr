img <- gen_image_color(200L, 200L, "white")
rec <- rectangle(50, 50, 100, 80)
image_draw_rectangle_gradient_ex(img, rec, "tomato", "gold", "steelblue", "white")
img
unload_image(img)
