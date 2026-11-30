# Vector2 Refract

Vector2 Refract

## Usage

``` r
vector2_refract(v, n, r)
```

## Arguments

- v:

  A numeric vector of length 2.

- n:

  A numeric vector of length 2.

- r:

  A number.

## Value

A numeric vector of length 2 (x, y): the refracted direction of `v`
through a surface with unit normal `n` and index-of-refraction ratio
`r`.

## See also

Other raymath — Vector2:
[`vector2_add()`](https://raylibr.jeroenjanssens.com/reference/vector2_add.md),
[`vector2_add_value()`](https://raylibr.jeroenjanssens.com/reference/vector2_add_value.md),
[`vector2_angle()`](https://raylibr.jeroenjanssens.com/reference/vector2_angle.md),
[`vector2_clamp()`](https://raylibr.jeroenjanssens.com/reference/vector2_clamp.md),
[`vector2_clamp_value()`](https://raylibr.jeroenjanssens.com/reference/vector2_clamp_value.md),
[`vector2_cross_product()`](https://raylibr.jeroenjanssens.com/reference/vector2_cross_product.md),
[`vector2_distance()`](https://raylibr.jeroenjanssens.com/reference/vector2_distance.md),
[`vector2_distance_sqr()`](https://raylibr.jeroenjanssens.com/reference/vector2_distance_sqr.md),
[`vector2_divide()`](https://raylibr.jeroenjanssens.com/reference/vector2_divide.md),
[`vector2_dot_product()`](https://raylibr.jeroenjanssens.com/reference/vector2_dot_product.md),
[`vector2_equals()`](https://raylibr.jeroenjanssens.com/reference/vector2_equals.md),
[`vector2_invert()`](https://raylibr.jeroenjanssens.com/reference/vector2_invert.md),
[`vector2_length()`](https://raylibr.jeroenjanssens.com/reference/vector2_length.md),
[`vector2_length_sqr()`](https://raylibr.jeroenjanssens.com/reference/vector2_length_sqr.md),
[`vector2_lerp()`](https://raylibr.jeroenjanssens.com/reference/vector2_lerp.md),
[`vector2_line_angle()`](https://raylibr.jeroenjanssens.com/reference/vector2_line_angle.md),
[`vector2_max()`](https://raylibr.jeroenjanssens.com/reference/vector2_max.md),
[`vector2_min()`](https://raylibr.jeroenjanssens.com/reference/vector2_min.md),
[`vector2_move_towards()`](https://raylibr.jeroenjanssens.com/reference/vector2_move_towards.md),
[`vector2_multiply()`](https://raylibr.jeroenjanssens.com/reference/vector2_multiply.md),
[`vector2_negate()`](https://raylibr.jeroenjanssens.com/reference/vector2_negate.md),
[`vector2_normalize()`](https://raylibr.jeroenjanssens.com/reference/vector2_normalize.md),
[`vector2_one()`](https://raylibr.jeroenjanssens.com/reference/vector2_one.md),
[`vector2_reflect()`](https://raylibr.jeroenjanssens.com/reference/vector2_reflect.md),
[`vector2_rotate()`](https://raylibr.jeroenjanssens.com/reference/vector2_rotate.md),
[`vector2_scale()`](https://raylibr.jeroenjanssens.com/reference/vector2_scale.md),
[`vector2_subtract()`](https://raylibr.jeroenjanssens.com/reference/vector2_subtract.md),
[`vector2_subtract_value()`](https://raylibr.jeroenjanssens.com/reference/vector2_subtract_value.md),
[`vector2_transform()`](https://raylibr.jeroenjanssens.com/reference/vector2_transform.md),
[`vector2_zero()`](https://raylibr.jeroenjanssens.com/reference/vector2_zero.md)

## Examples

``` r
vector2_refract(c(100, 100), c(100, 100), 0.0)
#>    x    y 
#> -100 -100 
```
