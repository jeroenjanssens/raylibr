# examplesIf: has_display()
raylibr_screenshot(function() {
  draw_rectangle(0L, 0L, 640L, 480L, "lightgray")
  begin_scissor_mode(100L, 100L, 300L, 200L)
  draw_rectangle(0L, 0L, 640L, 480L, "skyblue")
  end_scissor_mode()
})
