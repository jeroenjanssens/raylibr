img <- gen_image_color(200L, 200L, "white")
# Vertices in counter-clockwise order
image_draw_triangle(img, c(100, 10), c(10, 190), c(190, 190), "blue")
img
unload_image(img)
