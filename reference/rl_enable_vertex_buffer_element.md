# Rl Enable Vertex Buffer Element

Rl Enable Vertex Buffer Element

## Usage

``` r
rl_enable_vertex_buffer_element(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  rl_enable_vertex_buffer_element(0L)
  rl_disable_vertex_buffer_element()
})
```
