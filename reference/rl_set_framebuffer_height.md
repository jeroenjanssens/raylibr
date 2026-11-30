# Rl Set Framebuffer Height

Rl Set Framebuffer Height

## Usage

``` r
rl_set_framebuffer_height(height)
```

## Arguments

- height:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  old <- rl_get_framebuffer_height()
  rl_set_framebuffer_height(600L)
  rl_set_framebuffer_height(old)
})
```
