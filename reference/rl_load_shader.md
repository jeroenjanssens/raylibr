# Rl Load Shader

Rl Load Shader

## Usage

``` r
rl_load_shader(code, type)
```

## Arguments

- code:

  A string.

- type:

  An integer.

## Value

A single integer: the OpenGL ID of the compiled shader object, or 0 if
compilation failed.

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
    "void main() { finalColor = vec4(1.0, 0.5, 0.0, 1.0); }"
  ), collapse = "\n")
  vs_id <- rl_load_shader(vs_src, 35633L)  # GL_VERTEX_SHADER
  fs_id <- rl_load_shader(fs_src, 35632L)  # GL_FRAGMENT_SHADER
  rl_unload_shader(vs_id)
  rl_unload_shader(fs_id)
})
```
