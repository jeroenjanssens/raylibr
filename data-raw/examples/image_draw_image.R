img <- gen_image_color(200L, 200L, "white")
src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
image_draw_image(img, src, 20L, 20L, "white")
unload_image(src)
img
unload_image(img)
