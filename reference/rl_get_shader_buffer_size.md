# Rl Get Shader Buffer Size

Rl Get Shader Buffer Size

## Usage

``` r
rl_get_shader_buffer_size(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

A single integer: the size of shader storage buffer object (SSBO) `id`
in bytes, or 0 if unavailable (requires OpenGL 4.3).

## Examples

``` r
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # Returns 0 on unsupported platforms.
  rl_get_shader_buffer_size(0L)
})
#> [1] 0
```
