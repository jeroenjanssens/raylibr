# Float Lerp

Float Lerp

## Usage

``` r
float_lerp(start, end, amount)
```

## Arguments

- start:

  A number.

- end:

  A number.

- amount:

  A number.

## Value

A single number: the linear interpolation between `start` and `end` at
`amount` (0.0 gives `start`, 1.0 gives `end`).

## See also

Other raymath — Float:
[`float_clamp()`](https://raylibr.jeroenjanssens.com/reference/float_clamp.md),
[`float_equals()`](https://raylibr.jeroenjanssens.com/reference/float_equals.md),
[`float_normalize()`](https://raylibr.jeroenjanssens.com/reference/float_normalize.md),
[`float_remap()`](https://raylibr.jeroenjanssens.com/reference/float_remap.md),
[`float_wrap()`](https://raylibr.jeroenjanssens.com/reference/float_wrap.md)

## Examples

``` r
float_lerp(0.0, 0.0, 0.0)
#> [1] 0
```
