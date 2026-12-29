img <- gen_image_color(200L, 200L, "white")
image_draw_line_ex(img, c(10, 10), c(190, 190), 5L, "red")
img
unload_image(img)
