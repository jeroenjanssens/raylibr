# Rl Bind Image Texture

Rl Bind Image Texture

## Usage

``` r
rl_bind_image_texture(id, index, format, readonly)
```

## Arguments

- id:

  A non-negative integer.

- index:

  A non-negative integer.

- format:

  An integer.

- readonly:

  A logical.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # Image textures require OpenGL 4.3 (not available on macOS).
  # This call is a no-op on unsupported platforms.
  id <- rl_get_texture_id_default()
  rl_bind_image_texture(id, 0L, 7L, TRUE)  # format 7 = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
})
```
