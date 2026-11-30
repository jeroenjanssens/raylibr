# Rl Set Blend Factors Separate

Rl Set Blend Factors Separate

## Usage

``` r
rl_set_blend_factors_separate(
  gl_src_rgb,
  gl_dst_rgb,
  gl_src_alpha,
  gl_dst_alpha,
  gl_eq_rgb,
  gl_eq_alpha
)
```

## Arguments

- gl_src_rgb:

  An integer.

- gl_dst_rgb:

  An integer.

- gl_src_alpha:

  An integer.

- gl_dst_alpha:

  An integer.

- gl_eq_rgb:

  An integer.

- gl_eq_alpha:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot(function() {
  clear_background("darkgray")
  rl_set_blend_mode(7L)  # RL_BLEND_CUSTOM_SEPARATE
  rl_set_blend_factors_separate(770L, 771L, 1L, 771L, 32774L, 32774L)
  draw_circle(180L, 150L, 60.0, color_alpha("limegreen", 0.7))
  draw_circle(220L, 150L, 60.0, color_alpha("yellow", 0.7))
  rl_set_blend_mode(0L)  # restore
})
```
