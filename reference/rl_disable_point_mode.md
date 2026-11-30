# Rl Disable Point Mode

Rl Disable Point Mode

## Usage

``` r
rl_disable_point_mode()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_enable_point_mode()
  draw_circle(200L, 150L, 50.0, "limegreen")
  rl_disable_point_mode()
  draw_circle(100L, 100L, 20.0, "gold")
})
```
