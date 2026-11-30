# Rl Tex Coord2f

Rl Tex Coord2f

## Usage

``` r
rl_tex_coord2f(x, y)
```

## Arguments

- x:

  A number.

- y:

  A number.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  img <- gen_image_checked(64L, 64L, 8L, 8L, "red", "white")
  tex <- load_texture_from_image(img)
  unload_image(img)
  raylibr_screenshot(function() {
    clear_background("darkgray")
    rl_enable_texture(tex$id)
    rl_begin(7L)  # RL_QUADS
    rl_color4ub(255L, 255L, 255L, 255L)
    rl_tex_coord2f(0.0, 0.0); rl_vertex2f(100.0, 80.0)
    rl_tex_coord2f(1.0, 0.0); rl_vertex2f(300.0, 80.0)
    rl_tex_coord2f(1.0, 1.0); rl_vertex2f(300.0, 220.0)
    rl_tex_coord2f(0.0, 1.0); rl_vertex2f(100.0, 220.0)
    rl_end()
    rl_disable_texture()
  })
  unload_texture(tex)
})
```
