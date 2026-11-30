# Float Normalize

Float Normalize

## Usage

``` r
float_normalize(value, start, end)
```

## Arguments

- value:

  A number.

- start:

  A number.

- end:

  A number.

## Value

A single number: `value` mapped from the range \[`start`, `end`\] to
\[0.0, 1.0\].

## See also

Other raymath — Float:
[`float_clamp()`](https://raylibr.jeroenjanssens.com/reference/float_clamp.md),
[`float_equals()`](https://raylibr.jeroenjanssens.com/reference/float_equals.md),
[`float_lerp()`](https://raylibr.jeroenjanssens.com/reference/float_lerp.md),
[`float_remap()`](https://raylibr.jeroenjanssens.com/reference/float_remap.md),
[`float_wrap()`](https://raylibr.jeroenjanssens.com/reference/float_wrap.md)

## Examples

``` r
float_normalize(0.0, 0.0, 0.0)
#> [1] NaN
```
