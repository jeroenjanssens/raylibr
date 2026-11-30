# Rl Color3f

Rl Color3f

## Usage

``` r
rl_color3f(x, y, z)
```

## Arguments

- x:

  A number.

- y:

  A number.

- z:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_begin(4L)  # RL_TRIANGLES
  rl_color3f(0.2, 0.8, 0.5)
  rl_vertex2f(200.0, 50.0)
  rl_vertex2f(100.0, 220.0)
  rl_vertex2f(300.0, 220.0)
  rl_end()
})
```
