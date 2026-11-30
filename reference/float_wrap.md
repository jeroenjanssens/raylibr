# Float Wrap

Float Wrap

## Usage

``` r
float_wrap(value, min, max)
```

## Arguments

- value:

  A number.

- min:

  A number.

- max:

  A number.

## Value

A single number: `value` wrapped cyclically to stay within \[`min`,
`max`\].

## See also

Other raymath — Float:
[`float_clamp()`](https://raylibr.jeroenjanssens.com/reference/float_clamp.md),
[`float_equals()`](https://raylibr.jeroenjanssens.com/reference/float_equals.md),
[`float_lerp()`](https://raylibr.jeroenjanssens.com/reference/float_lerp.md),
[`float_normalize()`](https://raylibr.jeroenjanssens.com/reference/float_normalize.md),
[`float_remap()`](https://raylibr.jeroenjanssens.com/reference/float_remap.md)

## Examples

``` r
float_wrap(0.0, 0.0, 0.0)
#> [1] NaN
```
