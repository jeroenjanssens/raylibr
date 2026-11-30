# Rl Unload Shader Program

Rl Unload Shader Program

## Usage

``` r
rl_unload_shader_program(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

No return value, called for the side effect of freeing the memory used
by `id`.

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
