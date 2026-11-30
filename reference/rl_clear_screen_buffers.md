# Rl Clear Screen Buffers

Rl Clear Screen Buffers

## Usage

``` r
rl_clear_screen_buffers()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  rl_clear_color(30L, 60L, 90L, 255L)
  rl_clear_screen_buffers()
  draw_circle(200L, 150L, 60.0, "gold")
})
```
