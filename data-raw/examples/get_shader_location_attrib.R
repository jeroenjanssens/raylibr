# examplesIf: has_display()
with_window({
  shader <- load_shader_from_memory("", "
    #version 330
    in vec2 fragTexCoord;
    in vec4 fragColor;
    out vec4 finalColor;
    void main() { finalColor = fragColor; }
  ")
  get_shader_location_attrib(shader, "vertexPosition")
  unload_shader(shader)
})
