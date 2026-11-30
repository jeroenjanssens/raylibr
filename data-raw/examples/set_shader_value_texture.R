# examplesIf: has_display()
with_window({
  shader <- load_shader_from_memory("", "
    #version 330
    uniform sampler2D myTex;
    in vec2 fragTexCoord;
    in vec4 fragColor;
    out vec4 finalColor;
    void main() { finalColor = texture(myTex, fragTexCoord) * fragColor; }
  ")
  tex <- load_texture_from_image(gen_image_color(16L, 16L, "blue"))
  loc <- get_shader_location(shader, "myTex")
  set_shader_value_texture(shader, loc, tex)
  unload_shader(shader)
  unload_texture(tex)
})
