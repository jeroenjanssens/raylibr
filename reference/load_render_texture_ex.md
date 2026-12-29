# Load Render Texture Ex

Load texture for rendering (framebuffer), with specific format.

## Usage

``` r
load_render_texture_ex(width, height, format)
```

## Arguments

- width:

  An integer.

- height:

  An integer.

- format:

  An integer.

## Value

An object of class `render_texture` with fields `id`, `texture`, and
`depth`: an off-screen render target of `width` x `height` pixels in the
given pixel `format`. Compressed formats are not supported and give a
render texture with `id` 0. Free it with
[`unload_render_texture()`](https://raylibr.jeroenjanssens.com/reference/unload_render_texture.md)
when no longer needed.

## Note

This function has been auto-generated from the following Raylib function
definition:

    RenderTexture2D LoadRenderTextureEx(int width, int height, int format);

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
[`image_copy()`](https://raylibr.jeroenjanssens.com/reference/image_copy.md),
[`image_draw_line_ex()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line_ex.md),
[`image_draw_triangle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle.md),
[`image_from_channel()`](https://raylibr.jeroenjanssens.com/reference/image_from_channel.md),
[`image_from_image()`](https://raylibr.jeroenjanssens.com/reference/image_from_image.md),
[`image_text()`](https://raylibr.jeroenjanssens.com/reference/image_text.md),
[`image_text_ex()`](https://raylibr.jeroenjanssens.com/reference/image_text_ex.md),
[`is_image_valid()`](https://raylibr.jeroenjanssens.com/reference/is_image_valid.md),
[`is_render_texture_valid()`](https://raylibr.jeroenjanssens.com/reference/is_render_texture_valid.md),
[`is_texture_valid()`](https://raylibr.jeroenjanssens.com/reference/is_texture_valid.md),
[`load_image()`](https://raylibr.jeroenjanssens.com/reference/load_image.md),
[`load_image_from_screen()`](https://raylibr.jeroenjanssens.com/reference/load_image_from_screen.md),
[`load_image_from_texture()`](https://raylibr.jeroenjanssens.com/reference/load_image_from_texture.md),
[`load_image_raw()`](https://raylibr.jeroenjanssens.com/reference/load_image_raw.md),
[`load_render_texture()`](https://raylibr.jeroenjanssens.com/reference/load_render_texture.md),
[`load_texture()`](https://raylibr.jeroenjanssens.com/reference/load_texture.md),
[`load_texture_from_image()`](https://raylibr.jeroenjanssens.com/reference/load_texture_from_image.md),
[`set_texture_filter()`](https://raylibr.jeroenjanssens.com/reference/set_texture_filter.md),
[`set_texture_wrap()`](https://raylibr.jeroenjanssens.com/reference/set_texture_wrap.md),
[`unload_image()`](https://raylibr.jeroenjanssens.com/reference/unload_image.md),
[`unload_render_texture()`](https://raylibr.jeroenjanssens.com/reference/unload_render_texture.md),
[`unload_texture()`](https://raylibr.jeroenjanssens.com/reference/unload_texture.md)

## Examples

``` r
with_window({
  rt <- load_render_texture_ex(320L, 240L, 7L)  # format 7 = PIXELFORMAT_UNCOMPRESSED_R8G8B8A8
  format <- rt$texture$format
  unload_render_texture(rt)
  format
})
#> [1] 7
```
