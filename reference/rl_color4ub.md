# Rl Color4ub

Rl Color4ub

## Usage

``` r
rl_color4ub(r, g, b, a)
```

## Arguments

- r:

  A non-negative integer (0-255).

- g:

  A non-negative integer (0-255).

- b:

  A non-negative integer (0-255).

- a:

  A non-negative integer (0-255).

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
