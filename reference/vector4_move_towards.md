# Vector4 Move Towards

Vector4 Move Towards

## Usage

``` r
vector4_move_towards(v, target, max_distance)
```

## Arguments

- v:

  A numeric vector of length 4.

- target:

  A numeric vector of length 4.

- max_distance:

  A number.

## Value

A numeric vector of length 4 (x, y, z, w): `v` moved toward `target` by
at most `max_distance`.

## See also

Other raymath — Vector4:
[`vector4_add()`](https://raylibr.jeroenjanssens.com/reference/vector4_add.md),
[`vector4_add_value()`](https://raylibr.jeroenjanssens.com/reference/vector4_add_value.md),
[`vector4_distance()`](https://raylibr.jeroenjanssens.com/reference/vector4_distance.md),
[`vector4_distance_sqr()`](https://raylibr.jeroenjanssens.com/reference/vector4_distance_sqr.md),
[`vector4_divide()`](https://raylibr.jeroenjanssens.com/reference/vector4_divide.md),
[`vector4_dot_product()`](https://raylibr.jeroenjanssens.com/reference/vector4_dot_product.md),
[`vector4_equals()`](https://raylibr.jeroenjanssens.com/reference/vector4_equals.md),
[`vector4_invert()`](https://raylibr.jeroenjanssens.com/reference/vector4_invert.md),
[`vector4_length()`](https://raylibr.jeroenjanssens.com/reference/vector4_length.md),
[`vector4_length_sqr()`](https://raylibr.jeroenjanssens.com/reference/vector4_length_sqr.md),
[`vector4_lerp()`](https://raylibr.jeroenjanssens.com/reference/vector4_lerp.md),
[`vector4_max()`](https://raylibr.jeroenjanssens.com/reference/vector4_max.md),
[`vector4_min()`](https://raylibr.jeroenjanssens.com/reference/vector4_min.md),
[`vector4_multiply()`](https://raylibr.jeroenjanssens.com/reference/vector4_multiply.md),
[`vector4_negate()`](https://raylibr.jeroenjanssens.com/reference/vector4_negate.md),
[`vector4_normalize()`](https://raylibr.jeroenjanssens.com/reference/vector4_normalize.md),
[`vector4_one()`](https://raylibr.jeroenjanssens.com/reference/vector4_one.md),
[`vector4_scale()`](https://raylibr.jeroenjanssens.com/reference/vector4_scale.md),
[`vector4_subtract()`](https://raylibr.jeroenjanssens.com/reference/vector4_subtract.md),
[`vector4_subtract_value()`](https://raylibr.jeroenjanssens.com/reference/vector4_subtract_value.md),
[`vector4_zero()`](https://raylibr.jeroenjanssens.com/reference/vector4_zero.md)

## Examples

``` r
vector4_move_towards(c(0, 0, 0, 1), c(0, 0, 0, 1), 0.0)
#> x y z w 
#> 0 0 0 1 
```
