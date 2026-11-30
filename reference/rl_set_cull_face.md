# Rl Set Cull Face

Rl Set Cull Face

## Usage

``` r
rl_set_cull_face(mode)
```

## Arguments

- mode:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot_3d(function() {
  rl_enable_backface_culling()
  rl_set_cull_face(1L)  # RL_CULL_FACE_BACK
  draw_cube(c(0, 0, 0), 2.0, 2.0, 2.0, "skyblue")
  rl_disable_backface_culling()
  rl_set_cull_face(1L)  # restore to default back-face culling
})
```
