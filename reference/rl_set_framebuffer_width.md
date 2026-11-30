# Rl Set Framebuffer Width

Rl Set Framebuffer Width

## Usage

``` r
rl_set_framebuffer_width(width)
```

## Arguments

- width:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  old <- rl_get_framebuffer_width()
  rl_set_framebuffer_width(800L)
  rl_set_framebuffer_width(old)
})
```
