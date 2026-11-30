# Rl Load Framebuffer

Rl Load Framebuffer

## Usage

``` r
rl_load_framebuffer()
```

## Value

A single integer: the OpenGL ID of the newly created empty framebuffer
object (FBO), or 0 if creation failed.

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
