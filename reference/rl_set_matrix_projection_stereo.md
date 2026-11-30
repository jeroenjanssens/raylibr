# Rl Set Matrix Projection Stereo

Rl Set Matrix Projection Stereo

## Usage

``` r
rl_set_matrix_projection_stereo(right, left)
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
  right_proj <- matrix_identity()
  left_proj  <- matrix_identity()
  rl_set_matrix_projection_stereo(right_proj, left_proj)
  rl_disable_stereo_render()
})
```
