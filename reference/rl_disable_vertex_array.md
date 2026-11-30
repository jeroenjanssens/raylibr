# Rl Disable Vertex Array

Rl Disable Vertex Array

## Usage

``` r
rl_disable_vertex_array()
```

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  vao <- rl_load_vertex_array()
  bound <- rl_enable_vertex_array(vao)
  rl_disable_vertex_array()
  rl_unload_vertex_array(vao)
  bound
})
#> [1] TRUE
```
