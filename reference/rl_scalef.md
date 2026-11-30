# Rl Scalef

Rl Scalef

## Usage

``` r
rl_scalef(x, y, z)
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
  rl_scalef(1.5, 1.5, 1.0)
  draw_circle(130L, 100L, 50.0, "orange")
  rl_pop_matrix()
})
```
