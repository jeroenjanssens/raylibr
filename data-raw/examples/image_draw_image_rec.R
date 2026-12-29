img <- gen_image_color(200L, 200L, "white")
src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
image_draw_image_rec(img, src, rectangle(0, 0, 30, 60), c(20, 20), "white")
unload_image(src)
img
unload_image(img)
