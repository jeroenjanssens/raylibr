# examplesIf: has_display()
with_window({
  fs_code <- paste(
    "#version 330",
    "in vec2 fragTexCoord;",
    "in vec4 fragColor;",
    "out vec4 finalColor;",
    "void main() { finalColor = fragColor; }",
    sep = "\n"
  )
  tmp <- tempfile(fileext = ".fs")
  writeLines(fs_code, tmp)
  shader <- load_shader("", tmp)
  is_shader_valid(shader)
  unload_shader(shader)
  unlink(tmp)
})
