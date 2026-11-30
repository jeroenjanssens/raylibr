# Rl Resize Framebuffer

Rl Resize Framebuffer

## Usage

``` r
rl_resize_framebuffer(width, height)
```

## Arguments

- width:

  An integer.

- height:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  old_w <- rl_get_framebuffer_width()
  old_h <- rl_get_framebuffer_height()
  rl_resize_framebuffer(800L, 600L)
  rl_resize_framebuffer(old_w, old_h)
})
```
