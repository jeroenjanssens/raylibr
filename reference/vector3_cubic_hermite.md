# Vector3 Cubic Hermite

Vector3 Cubic Hermite

## Usage

``` r
vector3_cubic_hermite(v1, tangent1, v2, tangent2, amount)
```

## Arguments

- v1:

  A numeric vector of length 3.

- tangent1:

  A numeric vector of length 3.

- v2:

  A numeric vector of length 3.

- tangent2:

  A numeric vector of length 3.

- amount:

  A number.

## Value

A numeric vector of length 3 (x, y, z): the cubic Hermite spline
interpolation between `v1` and `v2` at `amount`, using `tangent1` and
`tangent2` as tangent vectors.

## See also

Other raymath — Vector3:
[`vector3_add()`](https://raylibr.jeroenjanssens.com/reference/vector3_add.md),
[`vector3_add_value()`](https://raylibr.jeroenjanssens.com/reference/vector3_add_value.md),
[`vector3_angle()`](https://raylibr.jeroenjanssens.com/reference/vector3_angle.md),
[`vector3_barycenter()`](https://raylibr.jeroenjanssens.com/reference/vector3_barycenter.md),
[`vector3_clamp()`](https://raylibr.jeroenjanssens.com/reference/vector3_clamp.md),
[`vector3_clamp_value()`](https://raylibr.jeroenjanssens.com/reference/vector3_clamp_value.md),
[`vector3_cross_product()`](https://raylibr.jeroenjanssens.com/reference/vector3_cross_product.md),
[`vector3_distance()`](https://raylibr.jeroenjanssens.com/reference/vector3_distance.md),
[`vector3_distance_sqr()`](https://raylibr.jeroenjanssens.com/reference/vector3_distance_sqr.md),
[`vector3_divide()`](https://raylibr.jeroenjanssens.com/reference/vector3_divide.md),
[`vector3_dot_product()`](https://raylibr.jeroenjanssens.com/reference/vector3_dot_product.md),
[`vector3_equals()`](https://raylibr.jeroenjanssens.com/reference/vector3_equals.md),
[`vector3_invert()`](https://raylibr.jeroenjanssens.com/reference/vector3_invert.md),
[`vector3_length()`](https://raylibr.jeroenjanssens.com/reference/vector3_length.md),
[`vector3_length_sqr()`](https://raylibr.jeroenjanssens.com/reference/vector3_length_sqr.md),
[`vector3_lerp()`](https://raylibr.jeroenjanssens.com/reference/vector3_lerp.md),
[`vector3_max()`](https://raylibr.jeroenjanssens.com/reference/vector3_max.md),
[`vector3_min()`](https://raylibr.jeroenjanssens.com/reference/vector3_min.md),
[`vector3_move_towards()`](https://raylibr.jeroenjanssens.com/reference/vector3_move_towards.md),
[`vector3_multiply()`](https://raylibr.jeroenjanssens.com/reference/vector3_multiply.md),
[`vector3_negate()`](https://raylibr.jeroenjanssens.com/reference/vector3_negate.md),
[`vector3_normalize()`](https://raylibr.jeroenjanssens.com/reference/vector3_normalize.md),
[`vector3_one()`](https://raylibr.jeroenjanssens.com/reference/vector3_one.md),
[`vector3_ortho_normalize()`](https://raylibr.jeroenjanssens.com/reference/vector3_ortho_normalize.md),
[`vector3_perpendicular()`](https://raylibr.jeroenjanssens.com/reference/vector3_perpendicular.md),
[`vector3_project()`](https://raylibr.jeroenjanssens.com/reference/vector3_project.md),
[`vector3_reflect()`](https://raylibr.jeroenjanssens.com/reference/vector3_reflect.md),
[`vector3_refract()`](https://raylibr.jeroenjanssens.com/reference/vector3_refract.md),
[`vector3_reject()`](https://raylibr.jeroenjanssens.com/reference/vector3_reject.md),
[`vector3_rotate_by_axis_angle()`](https://raylibr.jeroenjanssens.com/reference/vector3_rotate_by_axis_angle.md),
[`vector3_rotate_by_quaternion()`](https://raylibr.jeroenjanssens.com/reference/vector3_rotate_by_quaternion.md),
[`vector3_scale()`](https://raylibr.jeroenjanssens.com/reference/vector3_scale.md),
[`vector3_subtract()`](https://raylibr.jeroenjanssens.com/reference/vector3_subtract.md),
[`vector3_subtract_value()`](https://raylibr.jeroenjanssens.com/reference/vector3_subtract_value.md),
[`vector3_transform()`](https://raylibr.jeroenjanssens.com/reference/vector3_transform.md),
[`vector3_unproject()`](https://raylibr.jeroenjanssens.com/reference/vector3_unproject.md),
[`vector3_zero()`](https://raylibr.jeroenjanssens.com/reference/vector3_zero.md)

## Examples

``` r
vector3_cubic_hermite(c(0, 0, 0), c(0, 0, 0), c(0, 0, 0), c(0, 0, 0), 0.0)
#> x y z 
#> 0 0 0 
```
