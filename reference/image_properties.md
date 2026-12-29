# Image properties

Get the width and height of an image in pixels, its number of mipmaps,
or its pixel format. They can't be set: use functions such as
[`image_resize()`](https://raylibr.jeroenjanssens.com/reference/image_resize.md),
[`image_mipmaps()`](https://raylibr.jeroenjanssens.com/reference/image_mipmaps.md)
and
[`image_format()`](https://raylibr.jeroenjanssens.com/reference/image_format.md)
instead.

## Usage

``` r
# S3 method for class 'image'
x$name

# S3 method for class 'image'
x[[i]]
```

## Arguments

- x:

  An image.

- name, i:

  The name of the property: `"width"`, `"height"`, `"mipmaps"` or
  `"format"`.

## Value

An integer. See
[`image_format()`](https://raylibr.jeroenjanssens.com/reference/image_format.md)
for the meaning of the formats.

## Examples

``` r
img <- gen_image_color(200L, 100L, "steelblue")
img$width
#> [1] 200
image_rotate_cw(img)
img$width
#> [1] 100
unload_image(img)
```
