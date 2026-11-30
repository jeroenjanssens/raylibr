# Float Equals

Float Equals

## Usage

``` r
float_equals(x, y)
```

## Arguments

- x:

  A number.

- y:

  A number.

## Value

A single integer: 1 if `x` and `y` are approximately equal (within a
relative tolerance of 1e-6), 0 otherwise.

## See also

Other raymath — Float:
[`float_clamp()`](https://raylibr.jeroenjanssens.com/reference/float_clamp.md),
[`float_lerp()`](https://raylibr.jeroenjanssens.com/reference/float_lerp.md),
[`float_normalize()`](https://raylibr.jeroenjanssens.com/reference/float_normalize.md),
[`float_remap()`](https://raylibr.jeroenjanssens.com/reference/float_remap.md),
[`float_wrap()`](https://raylibr.jeroenjanssens.com/reference/float_wrap.md)

## Examples

``` r
float_equals(0.0, 0.0)
#> [1] 1
```
