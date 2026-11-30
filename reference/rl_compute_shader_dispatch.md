# Rl Compute Shader Dispatch

Rl Compute Shader Dispatch

## Usage

``` r
rl_compute_shader_dispatch(group_x, group_y, group_z)
```

## Arguments

- group_x:

  A non-negative integer.

- group_y:

  A non-negative integer.

- group_z:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # Compute shaders require OpenGL 4.3 (not available on macOS).
  # This call is a no-op on unsupported platforms.
  rl_compute_shader_dispatch(1L, 1L, 1L)
})
```
