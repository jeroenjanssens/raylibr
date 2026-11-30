# Rl Disable Framebuffer

Rl Disable Framebuffer

## Usage

``` r
rl_disable_framebuffer()
```

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  fbo <- rl_load_framebuffer()
  rl_enable_framebuffer(fbo)
  rl_disable_framebuffer()
  rl_unload_framebuffer(fbo)
})
```
