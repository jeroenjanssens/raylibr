# Rl Disable Color Blend

Rl Disable Color Blend

## Usage

``` r
rl_disable_color_blend()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_enable_color_blend()
  draw_circle(180L, 150L, 60.0, color_alpha("red", 0.6))
  draw_circle(220L, 150L, 60.0, color_alpha("blue", 0.6))
  rl_disable_color_blend()
})
```
