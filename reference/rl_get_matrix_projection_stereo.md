# Rl Get Matrix Projection Stereo

Rl Get Matrix Projection Stereo

## Usage

``` r
rl_get_matrix_projection_stereo(eye)
```

## Arguments

- eye:

  An integer.

## Value

A 4 x 4 numeric matrix: the projection matrix for stereo eye `eye` (0 =
left, 1 = right).

## Examples

``` r
with_window({
  rl_enable_stereo_render()
  proj <- rl_get_matrix_projection_stereo(0L)  # left eye
  rl_disable_stereo_render()
  proj
})
#>      [,1] [,2] [,3] [,4]
#> [1,]    0    0    0    0
#> [2,]    0    0    0    0
#> [3,]    0    0    0    0
#> [4,]    0    0    0    0
```
