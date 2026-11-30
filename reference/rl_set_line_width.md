# Rl Set Line Width

Rl Set Line Width

## Usage

``` r
rl_set_line_width(width)
```

## Arguments

- width:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  old_w <- rl_get_line_width()
  rl_set_line_width(3.0)
  rl_begin(1L)  # RL_LINES
  rl_color4ub(255L, 255L, 0L, 255L)
  rl_vertex2f(50.0, 150.0)
  rl_vertex2f(350.0, 150.0)
  rl_end()
  rl_set_line_width(old_w)
})
```
