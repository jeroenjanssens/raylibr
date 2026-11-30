# End Texture Mode

Ends drawing to render texture.

## Usage

``` r
end_texture_mode()
```

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void EndTextureMode(void);

## See also

Other Rendering modes:
[`begin_blend_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_blend_mode.md),
[`begin_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_scissor_mode.md),
[`begin_texture_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_texture_mode.md),
[`end_blend_mode()`](https://raylibr.jeroenjanssens.com/reference/end_blend_mode.md),
[`end_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/end_scissor_mode.md)

## Examples

``` r
with_window({
  rt <- load_render_texture(200L, 150L)
  begin_texture_mode(rt)
  clear_background("navy")
  draw_circle(100L, 75L, 50.0, "gold")
  end_texture_mode()
  out <- raylibr_screenshot(function() draw_texture(rt$texture, 0L, 0L, "white"))
  unload_render_texture(rt)
  out
})
```
