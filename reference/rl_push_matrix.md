# Rl Push Matrix

Rl Push Matrix

## Usage

``` r
rl_push_matrix()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_push_matrix()
  rl_translatef(200.0, 150.0, 0.0)
  rl_rotatef(30.0, 0.0, 0.0, 1.0)
  draw_rectangle(-60L, -25L, 120L, 50L, "skyblue")
  rl_pop_matrix()
  draw_rectangle(10L, 10L, 50L, 30L, "gold")
})
```
