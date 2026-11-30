# Rl Cubemap Parameters

Rl Cubemap Parameters

## Usage

``` r
rl_cubemap_parameters(id, param, value)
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
  id <- rl_get_texture_id_default()
  rl_cubemap_parameters(id, 0x2800L, 0x2601L)  # GL_TEXTURE_MAG_FILTER = LINEAR
})
```
