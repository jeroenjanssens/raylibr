# Color From Hsv

Get a Color from HSV values, hue \\0..360\\, saturation/value \\0..1\\.

## Usage

``` r
color_from_hsv(hue, saturation, value)
```

## Arguments

- hue:

  A number.

- saturation:

  A number.

- value:

  A number.

## Value

A color (an object of class `color`): the RGBA color for the given `hue`
(0 to 360 degrees), `saturation` (0 to 1), and `value` (0 to 1).

## Note

This function has been auto-generated from the following Raylib function
definition:

    Color ColorFromHSV(float hue, float saturation, float value);

## See also

Other Colors:
[`as_color()`](https://raylibr.jeroenjanssens.com/reference/as_color.md),
[`color()`](https://raylibr.jeroenjanssens.com/reference/color.md),
[`color_alpha()`](https://raylibr.jeroenjanssens.com/reference/color_alpha.md),
[`color_alpha_blend()`](https://raylibr.jeroenjanssens.com/reference/color_alpha_blend.md),
[`color_brightness()`](https://raylibr.jeroenjanssens.com/reference/color_brightness.md),
[`color_contrast()`](https://raylibr.jeroenjanssens.com/reference/color_contrast.md),
[`color_from_normalized()`](https://raylibr.jeroenjanssens.com/reference/color_from_normalized.md),
[`color_is_equal()`](https://raylibr.jeroenjanssens.com/reference/color_is_equal.md),
[`color_lerp()`](https://raylibr.jeroenjanssens.com/reference/color_lerp.md),
[`color_normalize()`](https://raylibr.jeroenjanssens.com/reference/color_normalize.md),
[`color_tint()`](https://raylibr.jeroenjanssens.com/reference/color_tint.md),
[`color_to_hsv()`](https://raylibr.jeroenjanssens.com/reference/color_to_hsv.md),
[`color_to_int()`](https://raylibr.jeroenjanssens.com/reference/color_to_int.md),
[`fade()`](https://raylibr.jeroenjanssens.com/reference/fade.md),
[`get_color()`](https://raylibr.jeroenjanssens.com/reference/get_color.md)

## Examples

``` r
color_from_hsv(0.0, 0.0, 0.0)
#> color(r = 0, g = 0, b = 0, a = 255) 
```
