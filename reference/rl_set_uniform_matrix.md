# Rl Set Uniform Matrix

Rl Set Uniform Matrix

## Usage

``` r
rl_set_uniform_matrix(loc_index, mat)
```

## Arguments

- loc_index:

  An integer.

- mat:

  A 4x4 numeric matrix.

## Value

No return value, called for side effects.

## Examples

``` r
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
  rl_enable_shader(prog_id)
  loc <- rl_get_location_uniform(prog_id, "mvp")
  rl_set_uniform_matrix(loc, matrix_identity())
  rl_disable_shader()
  rl_unload_shader_program(prog_id)
})
```
