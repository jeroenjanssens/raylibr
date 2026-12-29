img <- gen_image_color(200L, 200L, "white")
image_draw_line_v(img, c(10, 10), c(190, 100), "red")
img
unload_image(img)
