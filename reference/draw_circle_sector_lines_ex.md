# Draw Circle Sector Lines Ex

Draw circle sector outline with thickness.

## Usage

``` r
draw_circle_sector_lines_ex(
  center,
  radius,
  start_angle,
  end_angle,
  segments,
  thick,
  color
)
```

## Arguments

- center:

  A numeric vector of length 2.

- radius:

  A number.

- start_angle:

  A number.

- end_angle:

  A number.

- segments:

  An integer.

- thick:

  A number.

- color:

  A color.

## Value

No return value, called for the side effect of drawing.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void DrawCircleSectorLinesEx(Vector2 center, float radius, float startAngle, float endAngle, int segments, float thick, Color color);

## See also

Other Shapes (2D):
[`draw_circle()`](https://raylibr.jeroenjanssens.com/reference/draw_circle.md),
[`draw_circle_gradient()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_gradient.md),
[`draw_circle_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_lines.md),
[`draw_circle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_lines_ex.md),
[`draw_circle_lines_v()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_lines_v.md),
[`draw_circle_sector()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_sector.md),
[`draw_circle_sector_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_sector_lines.md),
[`draw_circle_v()`](https://raylibr.jeroenjanssens.com/reference/draw_circle_v.md),
[`draw_ellipse()`](https://raylibr.jeroenjanssens.com/reference/draw_ellipse.md),
[`draw_ellipse_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_ellipse_lines.md),
[`draw_ellipse_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_ellipse_lines_ex.md),
[`draw_ellipse_lines_v()`](https://raylibr.jeroenjanssens.com/reference/draw_ellipse_lines_v.md),
[`draw_ellipse_v()`](https://raylibr.jeroenjanssens.com/reference/draw_ellipse_v.md),
[`draw_line()`](https://raylibr.jeroenjanssens.com/reference/draw_line.md),
[`draw_line_bezier()`](https://raylibr.jeroenjanssens.com/reference/draw_line_bezier.md),
[`draw_line_dashed()`](https://raylibr.jeroenjanssens.com/reference/draw_line_dashed.md),
[`draw_line_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_line_ex.md),
[`draw_line_strip()`](https://raylibr.jeroenjanssens.com/reference/draw_line_strip.md),
[`draw_line_v()`](https://raylibr.jeroenjanssens.com/reference/draw_line_v.md),
[`draw_pixel()`](https://raylibr.jeroenjanssens.com/reference/draw_pixel.md),
[`draw_pixel_v()`](https://raylibr.jeroenjanssens.com/reference/draw_pixel_v.md),
[`draw_poly()`](https://raylibr.jeroenjanssens.com/reference/draw_poly.md),
[`draw_poly_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_poly_lines.md),
[`draw_poly_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_poly_lines_ex.md),
[`draw_rectangle()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle.md),
[`draw_rectangle_gradient_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_gradient_ex.md),
[`draw_rectangle_gradient_h()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_gradient_h.md),
[`draw_rectangle_gradient_v()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_gradient_v.md),
[`draw_rectangle_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_lines.md),
[`draw_rectangle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_lines_ex.md),
[`draw_rectangle_pro()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_pro.md),
[`draw_rectangle_rec()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_rec.md),
[`draw_rectangle_rounded()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_rounded.md),
[`draw_rectangle_rounded_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_rounded_lines.md),
[`draw_rectangle_rounded_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_rounded_lines_ex.md),
[`draw_rectangle_v()`](https://raylibr.jeroenjanssens.com/reference/draw_rectangle_v.md),
[`draw_ring()`](https://raylibr.jeroenjanssens.com/reference/draw_ring.md),
[`draw_ring_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_ring_lines.md),
[`draw_ring_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_ring_lines_ex.md),
[`draw_spline_basis()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_basis.md),
[`draw_spline_bezier_cubic()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_bezier_cubic.md),
[`draw_spline_bezier_quadratic()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_bezier_quadratic.md),
[`draw_spline_catmull_rom()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_catmull_rom.md),
[`draw_spline_linear()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_linear.md),
[`draw_spline_segment_basis()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_segment_basis.md),
[`draw_spline_segment_bezier_cubic()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_segment_bezier_cubic.md),
[`draw_spline_segment_bezier_quadratic()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_segment_bezier_quadratic.md),
[`draw_spline_segment_catmull_rom()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_segment_catmull_rom.md),
[`draw_spline_segment_linear()`](https://raylibr.jeroenjanssens.com/reference/draw_spline_segment_linear.md),
[`draw_triangle()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle.md),
[`draw_triangle_fan()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_fan.md),
[`draw_triangle_gradient()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_gradient.md),
[`draw_triangle_lines()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_lines.md),
[`draw_triangle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_lines_ex.md),
[`draw_triangle_strip()`](https://raylibr.jeroenjanssens.com/reference/draw_triangle_strip.md),
[`get_shapes_texture()`](https://raylibr.jeroenjanssens.com/reference/get_shapes_texture.md),
[`get_shapes_texture_rectangle()`](https://raylibr.jeroenjanssens.com/reference/get_shapes_texture_rectangle.md),
[`get_spline_point_basis()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_basis.md),
[`get_spline_point_bezier_cubic()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_bezier_cubic.md),
[`get_spline_point_bezier_quad()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_bezier_quad.md),
[`get_spline_point_bezier_quadratic()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_bezier_quadratic.md),
[`get_spline_point_catmull_rom()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_catmull_rom.md),
[`get_spline_point_linear()`](https://raylibr.jeroenjanssens.com/reference/get_spline_point_linear.md),
[`set_shapes_texture()`](https://raylibr.jeroenjanssens.com/reference/set_shapes_texture.md)

## Examples

``` r
raylibr_screenshot(function() draw_circle_sector_lines_ex(
                                  c(200, 150),
                                  80.0,
                                  0.0,
                                  270.0,
                                  36L,
                                  3.0,
                                  "red"
                                ))
```
