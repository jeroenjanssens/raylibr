img <- gen_image_color(200L, 200L, "white")
image_draw_rectangle_rec(img, rectangle(50, 50, 100, 80), "tomato")
img
unload_image(img)
