# Rl Vertex3f

Rl Vertex3f

## Usage

``` r
rl_vertex3f(x, y, z)
```

## Arguments

- x:

  A number.

- y:

  A number.

- z:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
raylibr_screenshot_3d(function() {
  rl_begin(4L)  # RL_TRIANGLES
  rl_color4ub(255L, 165L, 0L, 255L)
  rl_vertex3f(-1.0, -1.0, 0.0)
  rl_vertex3f( 1.0, -1.0, 0.0)
  rl_vertex3f( 0.0,  1.0, 0.0)
  rl_end()
})
```
