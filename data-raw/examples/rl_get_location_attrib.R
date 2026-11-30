# examplesIf: has_display()
with_window({
  vs_src <- paste(c(
    "#version 330",
    "in vec3 vertexPosition;",
    "uniform mat4 mvp;",
    "void main() { gl_Position = mvp * vec4(vertexPosition, 1.0); }"
  ), collapse = "\n")
  fs_src <- paste(c(
    "#version 330",
    "out vec4 finalColor;",
    "void main() { finalColor = vec4(1.0, 1.0, 1.0, 1.0); }"
  ), collapse = "\n")
  prog_id <- rl_load_shader_program(vs_src, fs_src)
  loc <- rl_get_location_attrib(prog_id, "vertexPosition")
  rl_unload_shader_program(prog_id)
  loc
})
