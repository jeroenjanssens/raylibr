# Rl Get Active Framebuffer

Rl Get Active Framebuffer

## Usage

``` r
rl_get_active_framebuffer()
```

## Value

A single integer: the OpenGL ID of the currently active framebuffer
object, or 0 if the default framebuffer is active.

## Examples

``` r
with_window({
  rl_get_active_framebuffer()  # 0 = default framebuffer
})
#> [1] 0
```
