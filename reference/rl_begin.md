# Rl Begin

Rl Begin

## Usage

``` r
rl_begin(mode)
```

## Arguments

- mode:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color4ub(255L, 100L, 50L, 255L)
  rl_vertex2f(200.0, 50.0)
  rl_vertex2f(100.0, 200.0)
  rl_vertex2f(300.0, 200.0)
  rl_end()
})
```
