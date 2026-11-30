# Rl Disable Stereo Render

Rl Disable Stereo Render

## Usage

``` r
rl_disable_stereo_render()
```

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  rl_enable_stereo_render()
  enabled <- rl_is_stereo_render_enabled()
  rl_disable_stereo_render()
  enabled
})
#> [1] TRUE
```
