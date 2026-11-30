# Rl Enable Shader

Rl Enable Shader

## Usage

``` r
rl_enable_shader(id)
```

## Arguments

- id:

  A non-negative integer.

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
    "void main() { finalColor = vec4(0.5, 0.5, 1.0, 1.0); }"
  ), collapse = "\n")
  prog_id <- rl_load_shader_program(vs_src, fs_src)
  rl_enable_shader(prog_id)
  rl_disable_shader()
  rl_unload_shader_program(prog_id)
})
```
