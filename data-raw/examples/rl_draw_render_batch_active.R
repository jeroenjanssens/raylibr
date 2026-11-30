# examplesIf: has_display()
raylibr_screenshot(function() {
  clear_background("darkgray")
  draw_circle(200L, 150L, 60.0, "tomato")
  rl_draw_render_batch_active()  # flush the batch immediately
  draw_rectangle(10L, 10L, 50L, 30L, "gold")
})
