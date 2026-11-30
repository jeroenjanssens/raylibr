# Rl Load Identity

Rl Load Identity

## Usage

``` r
rl_load_identity()
```

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_push_matrix()
  rl_translatef(200.0, 150.0, 0.0)
  rl_load_identity()  # reset to identity, translation cancelled
  draw_rectangle(80L, 60L, 120L, 80L, "coral")
  rl_pop_matrix()
})
```
