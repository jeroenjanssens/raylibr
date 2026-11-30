# Rl Framebuffer Complete

Rl Framebuffer Complete

## Usage

``` r
rl_framebuffer_complete(id)
```

## Arguments

- id:

  A non-negative integer.

## Value

`TRUE` if the framebuffer `id` is complete and ready to use, otherwise
`FALSE`.

## Examples

``` r
with_window({
  fbo <- rl_load_framebuffer()
  tex_id <- rl_load_texture_depth(256L, 256L, FALSE)
  rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth, texture2D, mip 0
  complete <- rl_framebuffer_complete(fbo)
  rl_unload_texture(tex_id)
  rl_unload_framebuffer(fbo)
  complete
})
#> [1] TRUE
```
