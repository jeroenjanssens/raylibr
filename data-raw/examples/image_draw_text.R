# examplesIf: has_display()
img <- gen_image_color(200L, 200L, "white")
with_window({
  image_draw_text(img, "Hello", 20L, 80L, 40L, "tomato")
})
img
unload_image(img)
