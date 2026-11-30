# Begin Scissor Mode

Begin scissor mode (define screen area for following drawing).

## Usage

``` r
begin_scissor_mode(x, y, width, height)
```

## Arguments

- x:

  An integer.

- y:

  An integer.

- width:

  An integer.

- height:

  An integer.

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void BeginScissorMode(int x, int y, int width, int height);

## See also

Other Rendering modes:
[`begin_blend_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_blend_mode.md),
[`begin_texture_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_texture_mode.md),
[`end_blend_mode()`](https://raylibr.jeroenjanssens.com/reference/end_blend_mode.md),
[`end_scissor_mode()`](https://raylibr.jeroenjanssens.com/reference/end_scissor_mode.md),
[`end_texture_mode()`](https://raylibr.jeroenjanssens.com/reference/end_texture_mode.md)

## Examples

``` r
raylibr_screenshot(function() {
  draw_rectangle(0L, 0L, 640L, 480L, "lightgray")
  begin_scissor_mode(100L, 100L, 300L, 200L)
  draw_rectangle(0L, 0L, 640L, 480L, "skyblue")
  end_scissor_mode()
})
```
