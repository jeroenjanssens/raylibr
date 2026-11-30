# Gui Draw Icon

Draw icon using pixel size at specified position.

## Usage

``` r
gui_draw_icon(icon_id, pos_x, pos_y, pixel_size, color)
```

## Arguments

- icon_id:

  An integer.

- pos_x:

  An integer.

- pos_y:

  An integer.

- pixel_size:

  An integer.

- color:

  A color.

## Value

No return value, called for the side effect of drawing.

## See also

Other raygui — State & style:
[`gui_disable()`](https://raylibr.jeroenjanssens.com/reference/gui_disable.md),
[`gui_disable_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_disable_tooltip.md),
[`gui_enable()`](https://raylibr.jeroenjanssens.com/reference/gui_enable.md),
[`gui_enable_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_enable_tooltip.md),
[`gui_get_font()`](https://raylibr.jeroenjanssens.com/reference/gui_get_font.md),
[`gui_get_state()`](https://raylibr.jeroenjanssens.com/reference/gui_get_state.md),
[`gui_get_style()`](https://raylibr.jeroenjanssens.com/reference/gui_get_style.md),
[`gui_get_text_width()`](https://raylibr.jeroenjanssens.com/reference/gui_get_text_width.md),
[`gui_is_locked()`](https://raylibr.jeroenjanssens.com/reference/gui_is_locked.md),
[`gui_load_style()`](https://raylibr.jeroenjanssens.com/reference/gui_load_style.md),
[`gui_load_style_default()`](https://raylibr.jeroenjanssens.com/reference/gui_load_style_default.md),
[`gui_lock()`](https://raylibr.jeroenjanssens.com/reference/gui_lock.md),
[`gui_set_alpha()`](https://raylibr.jeroenjanssens.com/reference/gui_set_alpha.md),
[`gui_set_font()`](https://raylibr.jeroenjanssens.com/reference/gui_set_font.md),
[`gui_set_icon_scale()`](https://raylibr.jeroenjanssens.com/reference/gui_set_icon_scale.md),
[`gui_set_state()`](https://raylibr.jeroenjanssens.com/reference/gui_set_state.md),
[`gui_set_style()`](https://raylibr.jeroenjanssens.com/reference/gui_set_style.md),
[`gui_set_tooltip()`](https://raylibr.jeroenjanssens.com/reference/gui_set_tooltip.md),
[`gui_unlock()`](https://raylibr.jeroenjanssens.com/reference/gui_unlock.md)

## Examples

``` r
raylibr_screenshot(function() {
  gui_draw_icon(gui_icon$heart, 50L, 50L, 4L, "red")
  gui_draw_icon(gui_icon$star, 150L, 50L, 4L, "yellow")
  gui_draw_icon(gui_icon$gear, 250L, 50L, 4L, "white")
})
```
