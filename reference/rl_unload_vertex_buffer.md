# Rl Unload Vertex Buffer

Rl Unload Vertex Buffer

## Usage

``` r
rl_unload_vertex_buffer(vbo_id)
```

## Arguments

- vbo_id:

  A non-negative integer.

## Value

No return value, called for the side effect of freeing the memory used
by `vbo_id`.

## Examples

``` r
with_window({
  # VBO ID 0 is a no-op in OpenGL (safe to "unload")
  rl_unload_vertex_buffer(0L)
})
```
