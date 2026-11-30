# examplesIf: has_display()
with_window({
  begin_drawing()
  clear_background("navy")
  draw_text("Captured!", 60L, 100L, 24L, "white")
  end_drawing()
  load_image_from_screen()
})
