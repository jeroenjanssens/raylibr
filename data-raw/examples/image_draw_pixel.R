img <- gen_image_color(200L, 200L, "white")
image_draw_pixel(img, seq(10L, 190L, 5L), 100L, "red")  # Several pixels
img
unload_image(img)
