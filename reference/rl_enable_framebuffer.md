# Rl Enable Framebuffer

Rl Enable Framebuffer

## Usage

``` r
rl_enable_framebuffer(id)
```

## Arguments

- id:

  A non-negative integer.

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
