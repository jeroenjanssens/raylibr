# Begin Shader Mode

Begin custom shader drawing.

## Usage

``` r
begin_shader_mode(shader)
```

## Arguments

- shader:

  A shader.

## Value

No return value, called for side effects.

## Note

This function has been auto-generated from the following Raylib function
definition:

    void BeginShaderMode(Shader shader);

## See also

Other Shaders:
[`end_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/end_shader_mode.md),
[`get_shader_location()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location.md),
[`get_shader_location_attrib()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location_attrib.md),
[`is_shader_valid()`](https://raylibr.jeroenjanssens.com/reference/is_shader_valid.md),
[`load_shader()`](https://raylibr.jeroenjanssens.com/reference/load_shader.md),
[`load_shader_from_memory()`](https://raylibr.jeroenjanssens.com/reference/load_shader_from_memory.md),
[`set_shader_value()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value.md),
[`set_shader_value_matrix()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value_matrix.md),
[`set_shader_value_texture()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value_texture.md),
[`unload_shader()`](https://raylibr.jeroenjanssens.com/reference/unload_shader.md)

## Examples

``` r
with_window({
  shader <- load_shader_from_memory("", "
    #version 330
    in vec2 fragTexCoord;
    in vec4 fragColor;
    out vec4 finalColor;
    void main() {
      finalColor = fragColor * vec4(1.0, 0.5, 0.5, 1.0);
    }
  ")
  img <- raylibr_screenshot(function() {
    begin_shader_mode(shader)
    draw_rectangle(50L, 50L, 300L, 200L, "blue")
    end_shader_mode()
  })
  unload_shader(shader)
  img
})
```
