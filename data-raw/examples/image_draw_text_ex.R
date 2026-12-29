# examplesIf: has_display()
img <- gen_image_color(200L, 200L, "white")
with_window({
  image_draw_text_ex(img, get_font_default(), "Hello", c(20, 80), 40, 4, "tomato")
})
img
unload_image(img)
