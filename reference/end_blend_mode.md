# End Blend Mode

End blending mode (reset to default: alpha blending).

## Usage

``` r
end_blend_mode()
```

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void EndBlendMode(void);

## See also

Other Rendering modes:
[`begin_blend_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_blend_mode.md),
[`begin_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_scissor_mode.md),
[`begin_texture_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_texture_mode.md),
[`end_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/end_scissor_mode.md),
[`end_texture_mode()`](https://raylibr.jeroenjanssens.com/reference/end_texture_mode.md)

## Examples

``` r
raylibr_screenshot(function() {
  draw_circle(140L, 200L, 100.0, "red")
  begin_blend_mode(1L)   # 1 = BLEND_ADDITIVE
  draw_circle(200L, 200L, 100.0, "blue")
  end_blend_mode()
})
```
