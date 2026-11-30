# examplesIf: has_display()
with_window({
  begin_drawing()
  clear_background("navy")
  draw_text("One frame rendered", 40L, 80L, 20L, "white")
  end_drawing()
  load_image_from_screen()
})
