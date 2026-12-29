img <- gen_image_color(200L, 200L, "white")
image_draw_triangle_lines(img, c(100, 10), c(10, 190), c(190, 190), "blue")
img
unload_image(img)
