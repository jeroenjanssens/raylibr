# Rl Copy Shader Buffer

Rl Copy Shader Buffer

## Usage

``` r
rl_copy_shader_buffer(dest_id, src_id, dest_offset, src_offset, count)
```

## Arguments

- dest_id:

  A non-negative integer.

- src_id:

  A non-negative integer.

- dest_offset:

  A non-negative integer.

- src_offset:

  A non-negative integer.

- count:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # This call is guarded and a no-op on unsupported platforms.
  rl_copy_shader_buffer(0L, 0L, 0L, 0L, 0L)
})
```
