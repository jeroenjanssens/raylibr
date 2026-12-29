img <- gen_image_color(200L, 200L, "white")
src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
image_draw_image_ex(img, src, c(100, 20), 45, 1.5, "white")
unload_image(src)
img
unload_image(img)
