# Rl Get Matrix View Offset Stereo

Rl Get Matrix View Offset Stereo

## Usage

``` r
rl_get_matrix_view_offset_stereo(eye)
```

## Arguments

- eye:

  An integer.

## Value

A 4 x 4 numeric matrix: the view offset matrix for stereo eye `eye` (0 =
left, 1 = right).

## Examples

``` r
with_window({
  rl_enable_stereo_render()
  offset <- rl_get_matrix_view_offset_stereo(1L)  # right eye
  rl_disable_stereo_render()
  offset
})
#>      [,1] [,2] [,3] [,4]
#> [1,]    0    0    0    0
#> [2,]    0    0    0    0
#> [3,]    0    0    0    0
#> [4,]    0    0    0    0
```
