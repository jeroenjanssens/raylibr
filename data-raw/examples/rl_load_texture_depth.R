# examplesIf: has_display()
with_window({
  depth_id <- rl_load_texture_depth(256L, 256L, FALSE)
  rl_unload_texture(depth_id)
})
