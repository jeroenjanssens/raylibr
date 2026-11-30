# Rl Unload Vertex Array

Rl Unload Vertex Array

## Usage

``` r
rl_unload_vertex_array(vao_id)
```

## Arguments

- vao_id:

  A non-negative integer.

## Value

No return value, called for the side effect of freeing the memory used
by `vao_id`.

## Examples

``` r
with_window({
  vao <- rl_load_vertex_array()
  rl_unload_vertex_array(vao)
})
```
