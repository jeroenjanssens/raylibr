# Mouse Button

Enum values for `mouse_button`.

## Usage

``` r
mouse_button
```

## Format

A named list of 7 numbers: the raylib values of the names in the table.

## Details

|           |       |
|-----------|-------|
| Name      | Value |
| `left`    | 0     |
| `right`   | 1     |
| `middle`  | 2     |
| `side`    | 3     |
| `extra`   | 4     |
| `forward` | 5     |
| `back`    | 6     |

## See also

Other Enums & constants:
[`camera_mode`](https://raylibr.jeroenjanssens.com/reference/camera_mode.md),
[`camera_projection`](https://raylibr.jeroenjanssens.com/reference/camera_projection.md),
[`flag`](https://raylibr.jeroenjanssens.com/reference/flag.md),
[`key`](https://raylibr.jeroenjanssens.com/reference/key.md),
[`log_level`](https://raylibr.jeroenjanssens.com/reference/log_level.md),
[`material_map_index`](https://raylibr.jeroenjanssens.com/reference/material_map_index.md),
[`mouse_cursor`](https://raylibr.jeroenjanssens.com/reference/mouse_cursor.md),
[`shader_uniform`](https://raylibr.jeroenjanssens.com/reference/shader_uniform.md)

## Examples

``` r
mouse_button$left
#> [1] 0
mouse_button$side
#> [1] 3
mouse_button$back
#> [1] 6
```
