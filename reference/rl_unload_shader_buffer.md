# Rl Unload Shader Buffer

Rl Unload Shader Buffer

## Usage

``` r
rl_unload_shader_buffer(ssbo_id)
```

## Arguments

- ssbo_id:

  A non-negative integer.

## Value

No return value, called for the side effect of freeing the memory used
by `ssbo_id`.

## Examples

``` r
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # Unloading buffer ID 0 is a no-op in OpenGL.
  rl_unload_shader_buffer(0L)
})
```
