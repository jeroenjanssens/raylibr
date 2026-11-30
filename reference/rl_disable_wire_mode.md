# Rl Disable Wire Mode

Rl Disable Wire Mode

## Usage

``` r
rl_disable_wire_mode()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot_3d(function() {
  rl_enable_wire_mode()
  draw_sphere(c(0, 0, 0), 1.0, "limegreen")
  rl_disable_wire_mode()
})
```
