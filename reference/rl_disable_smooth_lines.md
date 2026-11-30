# Rl Disable Smooth Lines

Rl Disable Smooth Lines

## Usage

``` r
rl_disable_smooth_lines()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_enable_smooth_lines()
  rl_begin(1L)  # RL_LINES
  rl_color4ub(255L, 255L, 100L, 255L)
  rl_vertex2f(50.0, 150.0)
  rl_vertex2f(350.0, 150.0)
  rl_end()
  rl_disable_smooth_lines()
})
```
