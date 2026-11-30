# Rl Enable Vertex Array

Rl Enable Vertex Array

## Usage

``` r
rl_enable_vertex_array(vao_id)
```

## Arguments

- vao_id:

  A non-negative integer.

## Value

`TRUE` if the vertex array object (VAO) with ID `vao_id` was
successfully bound, otherwise `FALSE`.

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
