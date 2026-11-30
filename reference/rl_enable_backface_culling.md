# Rl Enable Backface Culling

Rl Enable Backface Culling

## Usage

``` r
rl_enable_backface_culling()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot_3d(function() {
  rl_enable_backface_culling()
  draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "orange")
  rl_disable_backface_culling()
})
```
