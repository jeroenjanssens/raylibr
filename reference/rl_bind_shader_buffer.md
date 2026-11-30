# Rl Bind Shader Buffer

Rl Bind Shader Buffer

## Usage

``` r
rl_bind_shader_buffer(id, index)
```

## Arguments

- id:

  A non-negative integer.

- index:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # SSBOs require OpenGL 4.3 (not available on macOS).
  # Binding buffer ID 0 at index 0 is a no-op on unsupported platforms.
  rl_bind_shader_buffer(0L, 0L)
})
```
