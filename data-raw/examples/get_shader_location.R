# examplesIf: has_display()
with_window({
  shader <- load_shader_from_memory("", "
    #version 330
    uniform float brightness;
    in vec2 fragTexCoord;
    in vec4 fragColor;
    out vec4 finalColor;
    void main() { finalColor = fragColor * brightness; }
  ")
  get_shader_location(shader, "brightness")
  unload_shader(shader)
})
