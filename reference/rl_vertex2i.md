# Rl Vertex2i

Rl Vertex2i

## Usage

``` r
rl_vertex2i(x, y)
```

## Arguments

- x:

  An integer.

- y:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color4ub(50L, 150L, 255L, 255L)
  rl_vertex2i(200L, 50L)
  rl_vertex2i(100L, 200L)
  rl_vertex2i(300L, 200L)
  rl_end()
})
```
