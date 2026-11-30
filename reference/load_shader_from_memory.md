# Load Shader From Memory

Load shader from code strings and bind default locations.

## Usage

``` r
load_shader_from_memory(vs_code, fs_code)
```

## Arguments

- vs_code:

  A string.

- fs_code:

  A string.

## Value

An object of class `shader`: a shader program compiled from the GLSL
vertex shader source `vs_code` and fragment shader source `fs_code`,
with default attribute and uniform locations bound. Free it with
[`unload_shader()`](https://raylibr.jeroenjanssens.com/reference/unload_shader.md)
when no longer needed.

## Note

This function has been auto-generated from the following Raylib function
definition:

    Shader LoadShaderFromMemory(const char * vsCode, const char * fsCode);

## See also

Other Shaders:
[`begin_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_shader_mode.md),
[`end_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/end_shader_mode.md),
[`get_shader_location()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location.md),
[`get_shader_location_attrib()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location_attrib.md),
[`is_shader_valid()`](https://raylibr.jeroenjanssens.com/reference/is_shader_valid.md),
[`load_shader()`](https://raylibr.jeroenjanssens.com/reference/load_shader.md),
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
    void main() { finalColor = fragColor; }
  ")
  is_shader_valid(shader)
  unload_shader(shader)
})
```
