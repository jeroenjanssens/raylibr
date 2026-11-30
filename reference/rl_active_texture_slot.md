# Rl Active Texture Slot

Rl Active Texture Slot

## Usage

``` r
rl_active_texture_slot(slot)
```

## Arguments

- slot:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  texture <- load_texture_from_image(gen_image_checked(64L, 64L, 8L, 8L, "red", "white"))
  # Bind the texture to texture unit 1, e.g. for a shader with two samplers
  rl_active_texture_slot(1L)
  rl_enable_texture(texture$id)
  # Unbind it and make unit 0, raylib's default, active again
  rl_disable_texture()
  rl_active_texture_slot(0L)
  unload_texture(texture)
})
```
