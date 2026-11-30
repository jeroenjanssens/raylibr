# Rl Vertex2f

Rl Vertex2f

## Usage

``` r
rl_vertex2f(x, y)
```

## Arguments

- x:

  A number.

- y:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(7L)  # RL_QUADS
  rl_color4ub(100L, 200L, 100L, 255L)
  rl_vertex2f(100.0, 80.0)
  rl_vertex2f(300.0, 80.0)
  rl_vertex2f(300.0, 220.0)
  rl_vertex2f(100.0, 220.0)
  rl_end()
})
```
