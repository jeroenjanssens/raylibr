# Rl Set Point Size

Rl Set Point Size

## Usage

``` r
rl_set_point_size(size)
```

## Arguments

- size:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_enable_point_mode()
  old_sz <- rl_get_point_size()
  rl_set_point_size(8.0)
  rl_begin(4L)  # RL_TRIANGLES (points drawn at each vertex)
  rl_color4ub(255L, 220L, 50L, 255L)
  rl_vertex2f(200.0, 80.0)
  rl_vertex2f(100.0, 220.0)
  rl_vertex2f(300.0, 220.0)
  rl_end()
  rl_set_point_size(old_sz)
  rl_disable_point_mode()
})
```
