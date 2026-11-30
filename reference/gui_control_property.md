# Gui Control Property

Enum values for `gui_control_property`.

## Usage

``` r
gui_control_property
```

## Format

A named list of 16 integers: the raygui values of the names in the
table.

## Details

|                         |       |
|-------------------------|-------|
| Name                    | Value |
| `border_color_normal`   | 0     |
| `base_color_normal`     | 1     |
| `text_color_normal`     | 2     |
| `border_color_focused`  | 3     |
| `base_color_focused`    | 4     |
| `text_color_focused`    | 5     |
| `border_color_pressed`  | 6     |
| `base_color_pressed`    | 7     |
| `text_color_pressed`    | 8     |
| `border_color_disabled` | 9     |
| `base_color_disabled`   | 10    |
| `text_color_disabled`   | 11    |
| `border_width`          | 12    |
| `text_padding`          | 13    |
| `text_alignment`        | 14    |
| `baseprop16`            | 15    |

## See also

Other raygui — Enums:
[`gui_check_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_check_box_property.md),
[`gui_color_picker_property`](https://raylibr.jeroenjanssens.com/reference/gui_color_picker_property.md),
[`gui_combo_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_combo_box_property.md),
[`gui_control`](https://raylibr.jeroenjanssens.com/reference/gui_control.md),
[`gui_default_property`](https://raylibr.jeroenjanssens.com/reference/gui_default_property.md),
[`gui_dropdown_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_dropdown_box_property.md),
[`gui_icon`](https://raylibr.jeroenjanssens.com/reference/gui_icon.md),
[`gui_list_view_property`](https://raylibr.jeroenjanssens.com/reference/gui_list_view_property.md),
[`gui_progress_bar_property`](https://raylibr.jeroenjanssens.com/reference/gui_progress_bar_property.md),
[`gui_result`](https://raylibr.jeroenjanssens.com/reference/gui_result.md),
[`gui_scroll_bar_property`](https://raylibr.jeroenjanssens.com/reference/gui_scroll_bar_property.md),
[`gui_slider_property`](https://raylibr.jeroenjanssens.com/reference/gui_slider_property.md),
[`gui_state`](https://raylibr.jeroenjanssens.com/reference/gui_state.md),
[`gui_tab_bar_property`](https://raylibr.jeroenjanssens.com/reference/gui_tab_bar_property.md),
[`gui_text_alignment`](https://raylibr.jeroenjanssens.com/reference/gui_text_alignment.md),
[`gui_text_alignment_vertical`](https://raylibr.jeroenjanssens.com/reference/gui_text_alignment_vertical.md),
[`gui_text_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_text_box_property.md),
[`gui_text_wrap_mode`](https://raylibr.jeroenjanssens.com/reference/gui_text_wrap_mode.md),
[`gui_toggle_property`](https://raylibr.jeroenjanssens.com/reference/gui_toggle_property.md),
[`gui_value_box_property`](https://raylibr.jeroenjanssens.com/reference/gui_value_box_property.md)

## Examples

``` r
gui_control_property$border_color_normal
#> [1] 0
gui_control_property$base_color_pressed
#> [1] 7
gui_control_property$baseprop16
#> [1] 15
```
