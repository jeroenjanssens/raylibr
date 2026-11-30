# Load Shader

Load shader from files and bind default locations.

## Usage

``` r
load_shader(vs_file_name = "", fs_file_name)
```

## Arguments

- vs_file_name:

  A string.

- fs_file_name:

  A string.

## Value

An object of class `shader`: a shader program loaded from `vs_file_name`
(vertex) and `fs_file_name` (fragment), with default locations bound;
pass an empty string for either to use the built-in default. Free it
with
[`unload_shader()`](https://raylibr.jeroenjanssens.com/reference/unload_shader.md)
when no longer needed.

## Note

This function has been auto-generated from the following Raylib function
definition:

    Shader LoadShader(const char * vsFileName, const char * fsFileName);

## See also

Other Shaders:
[`begin_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/begin_shader_mode.md),
[`end_shader_mode()`](https://raylibr.jeroenjanssens.com/reference/end_shader_mode.md),
[`get_shader_location()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location.md),
[`get_shader_location_attrib()`](https://raylibr.jeroenjanssens.com/reference/get_shader_location_attrib.md),
[`is_shader_valid()`](https://raylibr.jeroenjanssens.com/reference/is_shader_valid.md),
[`load_shader_from_memory()`](https://raylibr.jeroenjanssens.com/reference/load_shader_from_memory.md),
[`set_shader_value()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value.md),
[`set_shader_value_matrix()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value_matrix.md),
[`set_shader_value_texture()`](https://raylibr.jeroenjanssens.com/reference/set_shader_value_texture.md),
[`unload_shader()`](https://raylibr.jeroenjanssens.com/reference/unload_shader.md)

## Examples

``` r
with_window({
  fs_code <- paste(
    "#version 330",
    "in vec2 fragTexCoord;",
    "in vec4 fragColor;",
    "out vec4 finalColor;",
    "void main() { finalColor = fragColor; }",
    sep = "\n"
  )
  tmp <- tempfile(fileext = ".fs")
  writeLines(fs_code, tmp)
  shader <- load_shader("", tmp)
  is_shader_valid(shader)
  unload_shader(shader)
  unlink(tmp)
})
```
