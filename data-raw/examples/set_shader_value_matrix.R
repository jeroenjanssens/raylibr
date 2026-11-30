# examplesIf: has_display()
with_window({
  shader <- load_shader_from_memory("", "
    #version 330
    uniform mat4 myMatrix;
    in vec2 fragTexCoord;
    in vec4 fragColor;
    out vec4 finalColor;
    void main() { finalColor = fragColor; }
  ")
  loc <- get_shader_location(shader, "myMatrix")
  set_shader_value_matrix(shader, loc, matrix_identity())
  unload_shader(shader)
})
