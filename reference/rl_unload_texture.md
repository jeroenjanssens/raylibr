# Rl Unload Texture

Rl Unload Texture

## Usage

``` r
rl_unload_texture(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

No return value, called for the side effect of freeing the memory used
by `id`.

## Examples

``` r
with_window({
  img <- gen_image_color(64L, 64L, "red")
  tex <- load_texture_from_image(img)
  unload_image(img)
  rl_unload_texture(tex$id)
})
```
