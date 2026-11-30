# Gui Scroll Panel

Scroll panel control, returns scroll offset and view rectangle.

## Usage

``` r
gui_scroll_panel(bounds, text, content, scroll, view)
```

## Arguments

- bounds:

  A rectangle.

- text:

  A string.

- content:

  A rectangle (content area).

- scroll:

  A numeric vector of length 2 (current scroll offset).

- view:

  A rectangle (current view area).

## Value

A list with `result`, a single integer (always 0); `scroll`, the updated
scroll offset as a numeric vector of length 2 (x, y), in pixels; and
`view`, the visible part of the panel as a rectangle, to use with
[`begin_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_scissor_mode.md)
when drawing the content.

## See also

Other raygui — Controls:
[`gui_button()`](https://raylibr.jeroenjanssens.com/reference/gui_button.md),
[`gui_check_box()`](https://raylibr.jeroenjanssens.com/reference/gui_check_box.md),
[`gui_color_bar_alpha()`](https://raylibr.jeroenjanssens.com/reference/gui_color_bar_alpha.md),
[`gui_color_bar_hue()`](https://raylibr.jeroenjanssens.com/reference/gui_color_bar_hue.md),
[`gui_color_panel()`](https://raylibr.jeroenjanssens.com/reference/gui_color_panel.md),
[`gui_color_panel_hsv()`](https://raylibr.jeroenjanssens.com/reference/gui_color_panel_hsv.md),
[`gui_color_picker()`](https://raylibr.jeroenjanssens.com/reference/gui_color_picker.md),
[`gui_color_picker_hsv()`](https://raylibr.jeroenjanssens.com/reference/gui_color_picker_hsv.md),
[`gui_combo_box()`](https://raylibr.jeroenjanssens.com/reference/gui_combo_box.md),
[`gui_dropdown_box()`](https://raylibr.jeroenjanssens.com/reference/gui_dropdown_box.md),
[`gui_dummy_rec()`](https://raylibr.jeroenjanssens.com/reference/gui_dummy_rec.md),
[`gui_grid()`](https://raylibr.jeroenjanssens.com/reference/gui_grid.md),
[`gui_group_box()`](https://raylibr.jeroenjanssens.com/reference/gui_group_box.md),
[`gui_label()`](https://raylibr.jeroenjanssens.com/reference/gui_label.md),
[`gui_label_button()`](https://raylibr.jeroenjanssens.com/reference/gui_label_button.md),
[`gui_line()`](https://raylibr.jeroenjanssens.com/reference/gui_line.md),
[`gui_list_view()`](https://raylibr.jeroenjanssens.com/reference/gui_list_view.md),
[`gui_message_box()`](https://raylibr.jeroenjanssens.com/reference/gui_message_box.md),
[`gui_panel()`](https://raylibr.jeroenjanssens.com/reference/gui_panel.md),
[`gui_progress_bar()`](https://raylibr.jeroenjanssens.com/reference/gui_progress_bar.md),
[`gui_slider()`](https://raylibr.jeroenjanssens.com/reference/gui_slider.md),
[`gui_slider_bar()`](https://raylibr.jeroenjanssens.com/reference/gui_slider_bar.md),
[`gui_spinner()`](https://raylibr.jeroenjanssens.com/reference/gui_spinner.md),
[`gui_status_bar()`](https://raylibr.jeroenjanssens.com/reference/gui_status_bar.md),
[`gui_tab_bar()`](https://raylibr.jeroenjanssens.com/reference/gui_tab_bar.md),
[`gui_text_box()`](https://raylibr.jeroenjanssens.com/reference/gui_text_box.md),
[`gui_text_input_box()`](https://raylibr.jeroenjanssens.com/reference/gui_text_input_box.md),
[`gui_toggle()`](https://raylibr.jeroenjanssens.com/reference/gui_toggle.md),
[`gui_toggle_group()`](https://raylibr.jeroenjanssens.com/reference/gui_toggle_group.md),
[`gui_toggle_slider()`](https://raylibr.jeroenjanssens.com/reference/gui_toggle_slider.md),
[`gui_value_box()`](https://raylibr.jeroenjanssens.com/reference/gui_value_box.md),
[`gui_value_box_float()`](https://raylibr.jeroenjanssens.com/reference/gui_value_box_float.md),
[`gui_window_box()`](https://raylibr.jeroenjanssens.com/reference/gui_window_box.md)

## Examples

``` r
state <- new.env()
state$scroll <- c(0, -50)
img <- raylibr_screenshot(function() {
  panel <- gui_scroll_panel(rectangle(20, 20, 300, 200), "Scroll panel",
                            rectangle(0, 0, 500, 400), state$scroll,
                            rectangle(0, 0, 0, 0))
  state$scroll <- panel$scroll
  view <- panel$view
  begin_scissor_mode(as.integer(view$x), as.integer(view$y),
                     as.integer(view$width), as.integer(view$height))
  # Content scrolls with the panel: offset its position by the scroll offset
  x <- as.integer(view$x + 150 + state$scroll[1])
  y <- as.integer(view$y + 150 + state$scroll[2])
  draw_circle(x, y, 80, "orange")
  end_scissor_mode()
})
state$scroll
#>   x   y 
#>   0 -50 
img
```
