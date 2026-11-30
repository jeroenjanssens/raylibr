# Rl Set Clip Planes

Rl Set Clip Planes

## Usage

``` r
rl_set_clip_planes(near_plane, far_plane)
```

## Arguments

- near_plane:

  A number.

- far_plane:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  rl_set_clip_planes(0.01, 1000.0)
  c(rl_get_cull_distance_near(), rl_get_cull_distance_far())
})
#> [1] 1e-02 1e+03
```
