# Rl Load Shader Program Ex

Rl Load Shader Program Ex

## Usage

``` r
rl_load_shader_program_ex(vs_id, fs_id)
```

## Arguments

- vs_id:

  A non-negative integer.

- fs_id:

  A non-negative integer.

## Value

A single integer: the OpenGL ID of the linked shader program, or 0 if
linking failed.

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
    "void main() { finalColor = vec4(1.0, 0.8, 0.2, 1.0); }"
  ), collapse = "\n")
  vs_id <- rl_load_shader(vs_src, 35633L)
  fs_id <- rl_load_shader(fs_src, 35632L)
  prog_id <- rl_load_shader_program_ex(vs_id, fs_id)
  rl_unload_shader_program(prog_id)
  rl_unload_shader(vs_id)
  rl_unload_shader(fs_id)
})
```
