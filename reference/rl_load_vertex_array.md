# Rl Load Vertex Array

Rl Load Vertex Array

## Usage

``` r
rl_load_vertex_array()
```

## Value

A single integer: the OpenGL ID of the newly created vertex array object
(VAO), or 0 if VAOs are not supported.

## Examples

``` r
with_window({
  vao <- rl_load_vertex_array()
  rl_unload_vertex_array(vao)
})
```
