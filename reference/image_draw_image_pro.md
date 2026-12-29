# Image Draw Image Pro

Draw a part of an image defined by a rectangle into destination
rectangle, with scaling and rotation, within an image.

## Usage

``` r
image_draw_image_pro(dst, src, src_rec, dst_rec, origin, rotation, tint)
```

## Arguments

- dst:

  An image.

- src:

  An image.

- src_rec:

  A rectangle.

- dst_rec:

  A rectangle.

- origin:

  A numeric vector of length 2.

- rotation:

  A number.

- tint:

  A color.

## Value

`dst`, invisibly. The image is changed in place, so the result doesn't
need to be assigned. Use
[`image_copy()`](https://raylibr.jeroenjanssens.com/reference/image_copy.md)
first to keep the original.

## Details

Raylib 6.2 ignores `origin` and `rotation`. Use
[`image_draw_image_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_image_ex.md)
to draw a rotated image.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void ImageDrawImagePro(Image * dst, Image src, Rectangle srcRec, Rectangle dstRec, Vector2 origin, float rotation, Color tint);

## See also

Other Textures & images:
[`draw_texture()`](https://raylibr.jeroenjanssens.com/reference/draw_texture.md),
[`draw_texture_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_ex.md),
[`draw_texture_n_patch()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_n_patch.md),
[`draw_texture_pro()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_pro.md),
[`draw_texture_rec()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_rec.md),
[`draw_texture_v()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_v.md),
[`export_image()`](https://raylibr.jeroenjanssens.com/reference/export_image.md),
[`export_image_as_code()`](https://raylibr.jeroenjanssens.com/reference/export_image_as_code.md),
[`gen_image_cellular()`](https://raylibr.jeroenjanssens.com/reference/gen_image_cellular.md),
[`gen_image_checked()`](https://raylibr.jeroenjanssens.com/reference/gen_image_checked.md),
[`gen_image_color()`](https://raylibr.jeroenjanssens.com/reference/gen_image_color.md),
[`gen_image_gradient_linear()`](https://raylibr.jeroenjanssens.com/reference/gen_image_gradient_linear.md),
[`gen_image_gradient_radial()`](https://raylibr.jeroenjanssens.com/reference/gen_image_gradient_radial.md),
[`gen_image_gradient_square()`](https://raylibr.jeroenjanssens.com/reference/gen_image_gradient_square.md),
[`gen_image_perlin_noise()`](https://raylibr.jeroenjanssens.com/reference/gen_image_perlin_noise.md),
[`gen_image_text()`](https://raylibr.jeroenjanssens.com/reference/gen_image_text.md),
[`gen_image_white_noise()`](https://raylibr.jeroenjanssens.com/reference/gen_image_white_noise.md),
[`get_image_alpha_border()`](https://raylibr.jeroenjanssens.com/reference/get_image_alpha_border.md),
[`get_image_color()`](https://raylibr.jeroenjanssens.com/reference/get_image_color.md),
[`get_pixel_data_size()`](https://raylibr.jeroenjanssens.com/reference/get_pixel_data_size.md),
[`image_alpha_clear()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_clear.md),
[`image_alpha_crop()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_crop.md),
[`image_alpha_mask()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_mask.md),
[`image_alpha_premultiply()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_premultiply.md),
[`image_blur_gaussian()`](https://raylibr.jeroenjanssens.com/reference/image_blur_gaussian.md),
[`image_clear_background()`](https://raylibr.jeroenjanssens.com/reference/image_clear_background.md),
[`image_color_brightness()`](https://raylibr.jeroenjanssens.com/reference/image_color_brightness.md),
[`image_color_contrast()`](https://raylibr.jeroenjanssens.com/reference/image_color_contrast.md),
[`image_color_grayscale()`](https://raylibr.jeroenjanssens.com/reference/image_color_grayscale.md),
[`image_color_invert()`](https://raylibr.jeroenjanssens.com/reference/image_color_invert.md),
[`image_color_replace()`](https://raylibr.jeroenjanssens.com/reference/image_color_replace.md),
[`image_color_tint()`](https://raylibr.jeroenjanssens.com/reference/image_color_tint.md),
[`image_copy()`](https://raylibr.jeroenjanssens.com/reference/image_copy.md),
[`image_crop()`](https://raylibr.jeroenjanssens.com/reference/image_crop.md),
[`image_dither()`](https://raylibr.jeroenjanssens.com/reference/image_dither.md),
[`image_draw_circle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle.md),
[`image_draw_circle_gradient()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle_gradient.md),
[`image_draw_circle_lines()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle_lines.md),
[`image_draw_circle_lines_v()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle_lines_v.md),
[`image_draw_circle_v()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle_v.md),
[`image_draw_image()`](https://raylibr.jeroenjanssens.com/reference/image_draw_image.md),
[`image_draw_image_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_image_ex.md),
[`image_draw_image_rec()`](https://raylibr.jeroenjanssens.com/reference/image_draw_image_rec.md),
[`image_draw_line()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line.md),
[`image_draw_line_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line_ex.md),
[`image_draw_line_strip()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line_strip.md),
[`image_draw_line_v()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line_v.md),
[`image_draw_pixel()`](https://raylibr.jeroenjanssens.com/reference/image_draw_pixel.md),
[`image_draw_pixel_v()`](https://raylibr.jeroenjanssens.com/reference/image_draw_pixel_v.md),
[`image_draw_rectangle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle.md),
[`image_draw_rectangle_gradient_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle_gradient_ex.md),
[`image_draw_rectangle_lines()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle_lines.md),
[`image_draw_rectangle_lines_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle_lines_ex.md),
[`image_draw_rectangle_pro()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle_pro.md),
[`image_draw_rectangle_rec()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle_rec.md),
[`image_draw_rectangle_v()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle_v.md),
[`image_draw_text()`](https://raylibr.jeroenjanssens.com/reference/image_draw_text.md),
[`image_draw_text_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_text_ex.md),
[`image_draw_triangle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle.md),
[`image_draw_triangle_fan()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle_fan.md),
[`image_draw_triangle_gradient()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle_gradient.md),
[`image_draw_triangle_lines()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle_lines.md),
[`image_draw_triangle_strip()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle_strip.md),
[`image_flip_horizontal()`](https://raylibr.jeroenjanssens.com/reference/image_flip_horizontal.md),
[`image_flip_vertical()`](https://raylibr.jeroenjanssens.com/reference/image_flip_vertical.md),
[`image_format()`](https://raylibr.jeroenjanssens.com/reference/image_format.md),
[`image_from_channel()`](https://raylibr.jeroenjanssens.com/reference/image_from_channel.md),
[`image_from_image()`](https://raylibr.jeroenjanssens.com/reference/image_from_image.md),
[`image_kernel_convolution()`](https://raylibr.jeroenjanssens.com/reference/image_kernel_convolution.md),
[`image_mipmaps()`](https://raylibr.jeroenjanssens.com/reference/image_mipmaps.md),
[`image_properties`](https://raylibr.jeroenjanssens.com/reference/image_properties.md),
[`image_resize()`](https://raylibr.jeroenjanssens.com/reference/image_resize.md),
[`image_resize_canvas()`](https://raylibr.jeroenjanssens.com/reference/image_resize_canvas.md),
[`image_resize_nn()`](https://raylibr.jeroenjanssens.com/reference/image_resize_nn.md),
[`image_rotate()`](https://raylibr.jeroenjanssens.com/reference/image_rotate.md),
[`image_rotate_ccw()`](https://raylibr.jeroenjanssens.com/reference/image_rotate_ccw.md),
[`image_rotate_cw()`](https://raylibr.jeroenjanssens.com/reference/image_rotate_cw.md),
[`image_text()`](https://raylibr.jeroenjanssens.com/reference/image_text.md),
[`image_text_ex()`](https://raylibr.jeroenjanssens.com/reference/image_text_ex.md),
[`image_to_pot()`](https://raylibr.jeroenjanssens.com/reference/image_to_pot.md),
[`is_image_valid()`](https://raylibr.jeroenjanssens.com/reference/is_image_valid.md),
[`is_render_texture_valid()`](https://raylibr.jeroenjanssens.com/reference/is_render_texture_valid.md),
[`is_texture_valid()`](https://raylibr.jeroenjanssens.com/reference/is_texture_valid.md),
[`load_image()`](https://raylibr.jeroenjanssens.com/reference/load_image.md),
[`load_image_from_screen()`](https://raylibr.jeroenjanssens.com/reference/load_image_from_screen.md),
[`load_image_from_texture()`](https://raylibr.jeroenjanssens.com/reference/load_image_from_texture.md),
[`load_image_raw()`](https://raylibr.jeroenjanssens.com/reference/load_image_raw.md),
[`load_render_texture()`](https://raylibr.jeroenjanssens.com/reference/load_render_texture.md),
[`load_render_texture_ex()`](https://raylibr.jeroenjanssens.com/reference/load_render_texture_ex.md),
[`load_texture()`](https://raylibr.jeroenjanssens.com/reference/load_texture.md),
[`load_texture_from_image()`](https://raylibr.jeroenjanssens.com/reference/load_texture_from_image.md),
[`set_texture_filter()`](https://raylibr.jeroenjanssens.com/reference/set_texture_filter.md),
[`set_texture_wrap()`](https://raylibr.jeroenjanssens.com/reference/set_texture_wrap.md),
[`unload_image()`](https://raylibr.jeroenjanssens.com/reference/unload_image.md),
[`unload_render_texture()`](https://raylibr.jeroenjanssens.com/reference/unload_render_texture.md),
[`unload_texture()`](https://raylibr.jeroenjanssens.com/reference/unload_texture.md)

## Examples

``` r
img <- gen_image_color(200L, 200L, "white")
src <- gen_image_checked(60L, 60L, 15L, 15L, "steelblue", "gold")
from <- rectangle(0, 0, 30, 30)
to <- rectangle(20, 20, 160, 160)
image_draw_image_pro(img, src, from, to, c(0, 0), 0, "white")
unload_image(src)
img

unload_image(img)
```
