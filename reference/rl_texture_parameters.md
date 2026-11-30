# Rl Texture Parameters

Rl Texture Parameters

## Usage

``` r
rl_texture_parameters(id, param, value)
```

## Arguments

- id:

  A non-negative integer.

- param:

  An integer.

- value:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  img <- gen_image_color(32L, 32L, "green")
  tex <- load_texture_from_image(img)
  unload_image(img)
  rl_texture_parameters(tex$id, 0x2800L, 0x2601L)  # GL_TEXTURE_MAG_FILTER = LINEAR
  rl_texture_parameters(tex$id, 0x2801L, 0x2601L)  # GL_TEXTURE_MIN_FILTER = LINEAR
  unload_texture(tex)
})
```
