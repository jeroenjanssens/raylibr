# Rl Set Blend Mode

Rl Set Blend Mode

## Usage

``` r
rl_set_blend_mode(mode)
```

## Arguments

- mode:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_set_blend_mode(1L)  # RL_BLEND_ADDITIVE
  draw_circle(180L, 150L, 60.0, "red")
  draw_circle(220L, 150L, 60.0, "blue")
  rl_set_blend_mode(0L)  # RL_BLEND_ALPHA (restore)
})
```
