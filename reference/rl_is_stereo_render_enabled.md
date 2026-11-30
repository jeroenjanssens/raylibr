# Rl Is Stereo Render Enabled

Rl Is Stereo Render Enabled

## Usage

``` r
rl_is_stereo_render_enabled()
```

## Value

`TRUE` if stereo rendering is currently enabled, otherwise `FALSE`.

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
