# examplesIf: has_display()
raylibr_screenshot(function() {
  draw_circle(140L, 200L, 100.0, "red")
  begin_blend_mode(1L)   # 1 = BLEND_ADDITIVE
  draw_circle(200L, 200L, 100.0, "blue")
  end_blend_mode()
})
