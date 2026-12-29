img <- gen_image_color(200L, 200L, "white")
src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
from <- rectangle(0, 0, 30, 30)
to <- rectangle(20, 20, 160, 160)
image_draw_image_pro(img, src, from, to, c(0, 0), 0, "white")
unload_image(src)
img
unload_image(img)
