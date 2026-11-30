# Begin Blend Mode

Begin blending mode (alpha, additive, multiplied, subtract, custom).

## Usage

``` r
begin_blend_mode(mode)
```

## Arguments

- mode:

  An integer.

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void BeginBlendMode(int mode);

## See also

Other Rendering modes:
[`begin_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_scissor_mode.md),
[`begin_texture_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_texture_mode.md),
[`end_blend_mode()`](https://raylibr.jeroenjanssens.com/reference/end_blend_mode.md),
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
