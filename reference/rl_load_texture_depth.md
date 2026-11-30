# Rl Load Texture Depth

Rl Load Texture Depth

## Usage

``` r
rl_load_texture_depth(width, height, use_render_buffer)
```

## Arguments

- width:

  An integer.

- height:

  An integer.

- use_render_buffer:

  A logical.

## Value

A single integer: the OpenGL ID of the depth texture or renderbuffer
created with the given dimensions, or 0 on failure.

## Examples

``` r
with_window({
  depth_id <- rl_load_texture_depth(256L, 256L, FALSE)
  rl_unload_texture(depth_id)
})
```
