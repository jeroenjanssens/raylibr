# Rl Color4f

Rl Color4f

## Usage

``` r
rl_color4f(x, y, z, w)
```

## Arguments

- x:

  A number.

- y:

  A number.

- z:

  A number.

- w:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color4f(1.0, 0.5, 0.0, 0.8)
  rl_vertex2f(200.0, 50.0)
  rl_vertex2f(100.0, 220.0)
  rl_vertex2f(300.0, 220.0)
  rl_end()
})
```
