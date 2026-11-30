# Rl Load Shader Program

Rl Load Shader Program

## Usage

``` r
rl_load_shader_program(vs_code, fs_code)
```

## Arguments

- vs_code:

  A string.

- fs_code:

  A string.

## Value

A single integer: the OpenGL ID of the linked shader program compiled
from `vs_code` and `fs_code`, or 0 if compilation or linking failed.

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
    "void main() { finalColor = vec4(0.2, 0.6, 1.0, 1.0); }"
  ), collapse = "\n")
  prog_id <- rl_load_shader_program(vs_src, fs_src)
  rl_unload_shader_program(prog_id)
})
```
