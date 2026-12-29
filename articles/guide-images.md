# Images & Textures

Raylib distinguishes between **images** (pixel data in CPU memory) and
**textures** (pixel data uploaded to the GPU). Images can be manipulated
freely. Textures can be drawn to the screen.

The typical pipeline is: load or generate an image, optionally
manipulate it, upload it as a texture, draw the texture.

## Generating images

raylibr can generate several kinds of procedural images:

``` r

imgs <- list(
  gen_image_checked(320L, 240L, 40L, 40L, "darkgray", "gray"),
  gen_image_gradient_linear(320L, 240L, 0L, "darkblue", "skyblue"),
  gen_image_perlin_noise(320L, 240L, 0L, 0L, 4.0),
  gen_image_cellular(320L, 240L, 32L)
)
positions <- list(c(0L, 0L), c(320L, 0L), c(0L, 240L), c(320L, 240L))
for (i in seq_along(imgs)) {
  tex <- load_texture_from_image(imgs[[i]])
  unload_image(imgs[[i]])
  draw_texture(tex, positions[[i]][1], positions[[i]][2], "white")
}
```

![Image rendered by raylibr](file6e5776a64b35.png)

Top-left: checkerboard (`gen_image_checked`). Top-right: linear gradient
(`gen_image_gradient_linear`). Bottom-left: Perlin noise
(`gen_image_perlin_noise`). Bottom-right: cellular/Voronoi
(`gen_image_cellular`).

Other generators include
[`gen_image_color()`](https://raylibr.jeroenjanssens.com/reference/gen_image_color.md),
[`gen_image_gradient_radial()`](https://raylibr.jeroenjanssens.com/reference/gen_image_gradient_radial.md),
[`gen_image_gradient_square()`](https://raylibr.jeroenjanssens.com/reference/gen_image_gradient_square.md),
and
[`gen_image_white_noise()`](https://raylibr.jeroenjanssens.com/reference/gen_image_white_noise.md).

## Loading images

Load an image from a file with
[`load_image()`](https://raylibr.jeroenjanssens.com/reference/load_image.md):

``` r

img <- load_image("photo.png")
# Supported formats: PNG, BMP, TGA, JPG, GIF, PSD, HDR, PIC, PNM, KTX, ASTC, DDS, PKM
```

Check validity with `is_image_valid(img)` and free memory with
`unload_image(img)`.

## Image manipulation

Images live in CPU memory, so you can change them before uploading them
to the GPU. This doesn’t need a window, except for drawing text.

These functions change the image itself. They also return it, so you can
use them in a pipe:

``` r

img <- gen_image_checked(200L, 200L, 25L, 25L, "steelblue", "gold") |>
  image_draw_circle(100L, 100L, 60L, "tomato") |>
  image_draw_text("raylibr", 55L, 90L, 24L, "white")
tex <- load_texture_from_image(img)

image_blur_gaussian(img, 6L)
image_rotate(img, 20L)
blurred <- load_texture_from_image(img)
unload_image(img)

draw_texture(tex, 40L, 100L, "white")
draw_texture(blurred, 340L, 70L, "white")
```

![Image rendered by raylibr](file6e5723619445.png)

- **Size and position**:
  [`image_resize()`](https://raylibr.jeroenjanssens.com/reference/image_resize.md),
  [`image_resize_nn()`](https://raylibr.jeroenjanssens.com/reference/image_resize_nn.md)
  (for pixel art),
  [`image_resize_canvas()`](https://raylibr.jeroenjanssens.com/reference/image_resize_canvas.md),
  [`image_crop()`](https://raylibr.jeroenjanssens.com/reference/image_crop.md),
  [`image_rotate()`](https://raylibr.jeroenjanssens.com/reference/image_rotate.md),
  [`image_flip_horizontal()`](https://raylibr.jeroenjanssens.com/reference/image_flip_horizontal.md),
  [`image_flip_vertical()`](https://raylibr.jeroenjanssens.com/reference/image_flip_vertical.md)
- **Color**:
  [`image_color_tint()`](https://raylibr.jeroenjanssens.com/reference/image_color_tint.md),
  [`image_color_invert()`](https://raylibr.jeroenjanssens.com/reference/image_color_invert.md),
  [`image_color_grayscale()`](https://raylibr.jeroenjanssens.com/reference/image_color_grayscale.md),
  [`image_color_contrast()`](https://raylibr.jeroenjanssens.com/reference/image_color_contrast.md),
  [`image_color_brightness()`](https://raylibr.jeroenjanssens.com/reference/image_color_brightness.md),
  [`image_color_replace()`](https://raylibr.jeroenjanssens.com/reference/image_color_replace.md)
- **Filters**:
  [`image_blur_gaussian()`](https://raylibr.jeroenjanssens.com/reference/image_blur_gaussian.md),
  [`image_kernel_convolution()`](https://raylibr.jeroenjanssens.com/reference/image_kernel_convolution.md),
  [`image_dither()`](https://raylibr.jeroenjanssens.com/reference/image_dither.md)
- **Transparency**:
  [`image_alpha_mask()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_mask.md),
  [`image_alpha_crop()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_crop.md),
  [`image_alpha_clear()`](https://raylibr.jeroenjanssens.com/reference/image_alpha_clear.md)
- **Drawing**:
  [`image_draw_line()`](https://raylibr.jeroenjanssens.com/reference/image_draw_line.md),
  [`image_draw_rectangle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_rectangle.md),
  [`image_draw_circle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_circle.md),
  [`image_draw_triangle()`](https://raylibr.jeroenjanssens.com/reference/image_draw_triangle.md),
  [`image_draw_image()`](https://raylibr.jeroenjanssens.com/reference/image_draw_image.md),
  [`image_draw_text()`](https://raylibr.jeroenjanssens.com/reference/image_draw_text.md),
  and more

The size of an image is in `img$width` and `img$height`.

To keep the original, or to use only a part of it, make a new image
first:

``` r

copy <- image_copy(img)
sub <- image_from_image(img, rectangle(0, 0, 100, 100))
channel <- image_from_channel(img, 0L)
```

## Drawing textures

Convert an image to a texture with
[`load_texture_from_image()`](https://raylibr.jeroenjanssens.com/reference/load_texture_from_image.md),
or load directly with
[`load_texture()`](https://raylibr.jeroenjanssens.com/reference/load_texture.md):

``` r

img <- gen_image_checked(64L, 64L, 8L, 8L, "purple", "mediumpurple")
tex <- load_texture_from_image(img)
unload_image(img)

draw_texture(tex, 40L, 40L, "white")
draw_texture_ex(tex, c(200, 40), 30.0, 2.5, "white")
draw_texture_pro(
  tex,
  rectangle(0, 0, 64, 64),
  rectangle(470, 260, 200, 200),
  c(100, 100), 45.0, "white"
)
```

![Image rendered by raylibr](file6e5748e83376.png)

- [`draw_texture()`](https://raylibr.jeroenjanssens.com/reference/draw_texture.md)
  draws at a position with a tint color
- [`draw_texture_ex()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_ex.md)
  adds rotation and scale
- [`draw_texture_pro()`](https://raylibr.jeroenjanssens.com/reference/draw_texture_pro.md)
  gives full control: source rectangle, destination rectangle, origin,
  and rotation

The image can be unloaded as soon as it has been uploaded as a texture.
The texture itself must stay loaded until the frame has been drawn:
Raylib collects draw calls in a batch and only sends them to the GPU at
[`end_drawing()`](https://raylibr.jeroenjanssens.com/reference/end_drawing.md),
so a texture unloaded before then is drawn as nothing. In a game loop,
load textures before the loop and call
[`unload_texture()`](https://raylibr.jeroenjanssens.com/reference/unload_texture.md)
after it. In these snippets the screenshot window is closed right after
the frame, which releases the textures with it.

## Render textures

A render texture lets you draw to an off-screen buffer, then use the
result as a regular texture. This is the basis for post-processing
effects:

``` r

target <- load_render_texture(800L, 600L)

begin_texture_mode(target)
  clear_background("black")
  draw_circle(400L, 300L, 100.0, "red")
end_texture_mode()

begin_drawing()
  draw_texture_rec(
    target$texture,
    rectangle(0, 0, 800, -600),
    c(0, 0), "white"
  )
end_drawing()

unload_render_texture(target)
```

Note the negative height in the source rectangle – render textures are
flipped vertically in OpenGL.

## Exporting images

Save an image to disk:

``` r

img <- load_image_from_screen()
export_image(img, "screenshot.png")
```

Supported export formats: PNG, BMP, TGA, JPG, KTX, RAW.
