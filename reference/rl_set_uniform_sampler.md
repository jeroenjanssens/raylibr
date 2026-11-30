# Rl Set Uniform Sampler

Rl Set Uniform Sampler

## Usage

``` r
rl_set_uniform_sampler(loc_index, texture_id)
```

## Arguments

- loc_index:

  An integer.

- texture_id:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  vs_src <- paste(c(
    "#version 330",
    "in vec3 vertexPosition;",
    "in vec2 vertexTexCoord;",
    "uniform mat4 mvp;",
    "out vec2 fragTexCoord;",
    "void main() { fragTexCoord = vertexTexCoord; gl_Position = mvp * vec4(vertexPosition, 1.0); }"
  ), collapse = "\n")
  fs_src <- paste(c(
    "#version 330",
    "uniform sampler2D texture0;",
    "in vec2 fragTexCoord;",
    "out vec4 finalColor;",
    "void main() { finalColor = texture(texture0, fragTexCoord); }"
  ), collapse = "\n")
  prog_id <- rl_load_shader_program(vs_src, fs_src)
  rl_enable_shader(prog_id)
  loc <- rl_get_location_uniform(prog_id, "texture0")
  tex_id <- rl_get_texture_id_default()
  rl_set_uniform_sampler(loc, tex_id)
  rl_disable_shader()
  rl_unload_shader_program(prog_id)
})
```
