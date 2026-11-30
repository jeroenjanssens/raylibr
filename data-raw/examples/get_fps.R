# examplesIf: has_display()
with_window({
  set_target_fps(30L)
  # The frame rate is averaged over the last frames
  for (i in 1:30) {
    begin_drawing()
    end_drawing()
  }
  get_fps()
})
