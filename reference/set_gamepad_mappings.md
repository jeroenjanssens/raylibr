# Set Gamepad Mappings

Set internal gamepad mappings (SDL_GameControllerDB).

## Usage

``` r
set_gamepad_mappings(mappings)
```

## Arguments

- mappings:

  A string.

## Value

A single integer: 1 if the SDL gamepad mapping string was parsed and
applied successfully, or 0 if parsing failed.

## Note

This function has been auto-generated from the following Raylib function
definition:

    int SetGamepadMappings(const char * mappings);

## See also

Other Input — Gamepad:
[`get_gamepad_axis_count()`](https://raylibr.jeroenjanssens.com/reference/get_gamepad_axis_count.md),
[`get_gamepad_axis_movement()`](https://raylibr.jeroenjanssens.com/reference/get_gamepad_axis_movement.md),
[`get_gamepad_button_pressed()`](https://raylibr.jeroenjanssens.com/reference/get_gamepad_button_pressed.md),
[`get_gamepad_name()`](https://raylibr.jeroenjanssens.com/reference/get_gamepad_name.md),
[`is_gamepad_available()`](https://raylibr.jeroenjanssens.com/reference/is_gamepad_available.md),
[`is_gamepad_button_down()`](https://raylibr.jeroenjanssens.com/reference/is_gamepad_button_down.md),
[`is_gamepad_button_pressed()`](https://raylibr.jeroenjanssens.com/reference/is_gamepad_button_pressed.md),
[`is_gamepad_button_released()`](https://raylibr.jeroenjanssens.com/reference/is_gamepad_button_released.md),
[`is_gamepad_button_up()`](https://raylibr.jeroenjanssens.com/reference/is_gamepad_button_up.md),
[`set_gamepad_vibration()`](https://raylibr.jeroenjanssens.com/reference/set_gamepad_vibration.md)

## Examples

``` r
with_window({
  set_gamepad_mappings("")
})
#> [1] 1
```
