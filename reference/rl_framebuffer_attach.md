# Rl Framebuffer Attach

Rl Framebuffer Attach

## Usage

``` r
rl_framebuffer_attach(id, tex_id, attach_type, tex_type, mip_level)
```

## Arguments

- id:

  A non-negative integer.

- tex_id:

  A non-negative integer.

- attach_type:

  An integer.

- tex_type:

  An integer.

- mip_level:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  fbo <- rl_load_framebuffer()
  tex_id <- rl_load_texture_depth(128L, 128L, FALSE)
  rl_framebuffer_attach(fbo, tex_id, 100L, 100L, 0L)  # depth attach, texture2D, mip 0
  rl_unload_texture(tex_id)
  rl_unload_framebuffer(fbo)
})
```
