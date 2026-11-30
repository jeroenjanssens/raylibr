# Float Remap

Float Remap

## Usage

``` r
float_remap(value, input_start, input_end, output_start, output_end)
```

## Arguments

- value:

  A number.

- input_start:

  A number.

- input_end:

  A number.

- output_start:

  A number.

- output_end:

  A number.

## Value

A single number: `value` remapped from the input range \[`input_start`,
`input_end`\] to the output range \[`output_start`, `output_end`\].

## See also

Other raymath — Float:
[`float_clamp()`](https://raylibr.jeroenjanssens.com/reference/float_clamp.md),
[`float_equals()`](https://raylibr.jeroenjanssens.com/reference/float_equals.md),
[`float_lerp()`](https://raylibr.jeroenjanssens.com/reference/float_lerp.md),
[`float_normalize()`](https://raylibr.jeroenjanssens.com/reference/float_normalize.md),
[`float_wrap()`](https://raylibr.jeroenjanssens.com/reference/float_wrap.md)

## Examples

``` r
float_remap(0.0, 0.0, 0.0, 0.0, 0.0)
#> [1] NaN
```
