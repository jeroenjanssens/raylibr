# Rl Disable Texture

Rl Disable Texture

## Usage

``` r
rl_disable_texture()
```

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  img <- gen_image_color(32L, 32L, "blue")
  tex <- load_texture_from_image(img)
  unload_image(img)
  rl_enable_texture(tex$id)
  rl_disable_texture()
  unload_texture(tex)
})
```
