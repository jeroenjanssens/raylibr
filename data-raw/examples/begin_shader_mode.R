# examplesIf: has_display()
with_window({
  shader <- load_shader_from_memory("", "
    #version 330
    in vec2 fragTexCoord;
    in vec4 fragColor;
    out vec4 finalColor;
    void main() {
      finalColor = fragColor * vec4(1.0, 0.5, 0.5, 1.0);
    }
  ")
  img <- raylibr_screenshot(function() {
    begin_shader_mode(shader)
    draw_rectangle(50L, 50L, 300L, 200L, "blue")
    end_shader_mode()
  })
  unload_shader(shader)
  img
})
