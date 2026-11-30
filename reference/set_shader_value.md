# Set shader value

Set shader uniform value.

## Usage

``` r
set_shader_value(shader, loc_index, value)
```

## Arguments

- shader:

  A shader.

- loc_index:

  An integer.

- value:

  A number or numerical vector of length 2, 3, or 4.

## Value

No return value, called for the side effect of setting the uniform of
`shader`.

## See also

Other Shaders:
[`begin_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_shader_mode.md),
[`end_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/end_shader_mode.md),
[`get_shader_location()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location.md),
[`get_shader_location_attrib()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location_attrib.md),
[`is_shader_valid()`](https://raylibr.jeroenjanssens.com/reference/is_shader_valid.md),
[`load_shader()`](https://raylibr.jeroenjanssens.com/reference/load_shader.md),
[`load_shader_from_memory()`](https://raylibr.jeroenjanssens.com/reference/load_shader_from_memory.md),
[`set_shader_value_matrix()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value_matrix.md),
[`set_shader_value_texture()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value_texture.md),
[`unload_shader()`](https://raylibr.jeroenjanssens.com/reference/unload_shader.md)

## Examples

``` r
fs <- c(
  "#version 330",
  "in vec4 fragColor;",
  "out vec4 finalColor;",
  "uniform vec3 tint;",
  "void main() { finalColor = vec4(fragColor.rgb * tint, fragColor.a); }"
)
with_window({
  shader <- load_shader_from_memory("", paste(fs, collapse = "\n"))
  set_shader_value(shader, get_shader_location(shader, "tint"), c(1, 0.5, 0))
  img <- raylibr_screenshot(function() {
    begin_shader_mode(shader)
    draw_rectangle(100L, 100L, 200L, 150L, "white")
    end_shader_mode()
  })
  unload_shader(shader)
  img
})
```
