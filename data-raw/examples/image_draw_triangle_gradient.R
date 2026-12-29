img <- gen_image_color(200L, 200L, "white")
image_draw_triangle_gradient(
  img, c(100, 10), c(10, 190), c(190, 190), "tomato", "gold", "steelblue"
)
img
unload_image(img)
