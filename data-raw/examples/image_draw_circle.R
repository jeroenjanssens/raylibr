img <- gen_image_color(200L, 200L, "white")
image_draw_circle(img, c(50L, 100L, 150L), 100L, 20L, c("tomato", "gold", "steelblue"))
img
unload_image(img)
