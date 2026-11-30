# Rl Viewport

Rl Viewport

## Usage

``` r
rl_viewport(x, y, width, height)
```

## Arguments

- x:

  An integer.

- y:

  An integer.

- width:

  An integer.

- height:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkblue")
  rl_viewport(50L, 50L, 300L, 200L)
  draw_circle(150L, 100L, 60.0, "gold")
  rl_viewport(0L, 0L, 400L, 300L)
})
```
