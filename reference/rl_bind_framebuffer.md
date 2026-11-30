# Rl Bind Framebuffer

Rl Bind Framebuffer

## Usage

``` r
rl_bind_framebuffer(target, framebuffer)
```

## Arguments

- target:

  A non-negative integer.

- framebuffer:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  fbo <- rl_load_framebuffer()
  rl_bind_framebuffer(36160L, fbo)  # GL_FRAMEBUFFER = 36160
  rl_bind_framebuffer(36160L, 0L)   # restore default framebuffer
  rl_unload_framebuffer(fbo)
})
```
