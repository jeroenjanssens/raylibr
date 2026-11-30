# Rl Set Matrix View Offset Stereo

Rl Set Matrix View Offset Stereo

## Usage

``` r
rl_set_matrix_view_offset_stereo(right, left)
```

## Arguments

- right:

  A 4x4 numeric matrix.

- left:

  A 4x4 numeric matrix.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  rl_enable_stereo_render()
  # Shift the view of each eye by half the distance between the eyes
  rl_set_matrix_view_offset_stereo(matrix_translate(-0.032, 0, 0), matrix_translate(0.032, 0, 0))
  rl_disable_stereo_render()
  rl_is_stereo_render_enabled()
})
#> [1] FALSE
```
