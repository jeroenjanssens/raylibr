# Rl Translatef

Rl Translatef

## Usage

``` r
rl_translatef(x, y, z)
```

## Arguments

- x:

  A number.

- y:

  A number.

- z:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_push_matrix()
  rl_translatef(130.0, 100.0, 0.0)
  draw_rectangle(-40L, -25L, 80L, 50L, "violet")
  rl_pop_matrix()
})
```
