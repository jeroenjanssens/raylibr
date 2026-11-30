# Rl Clear Color

Rl Clear Color

## Usage

``` r
rl_clear_color(r, g, b, a)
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
  rl_clear_color(30L, 60L, 90L, 255L)
  rl_clear_screen_buffers()
  draw_circle(200L, 150L, 60.0, "gold")
})
```
