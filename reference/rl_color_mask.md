# Rl Color Mask

Rl Color Mask

## Usage

``` r
rl_color_mask(r, g, b, a)
```

## Arguments

- r:

  A logical.

- g:

  A logical.

- b:

  A logical.

- a:

  A logical.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("white")
  rl_color_mask(TRUE, FALSE, FALSE, TRUE)  # draw only red channel
  draw_circle(200L, 150L, 80.0, "blue")   # only red component (0) written
  rl_color_mask(TRUE, TRUE, TRUE, TRUE)   # restore
})
```
