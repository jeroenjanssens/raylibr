# Rl Set Texture

Rl Set Texture

## Usage

``` r
rl_set_texture(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  id <- rl_get_texture_id_default()
  rl_set_texture(id)
  rl_set_texture(0L)  # reset to no texture
})
```
