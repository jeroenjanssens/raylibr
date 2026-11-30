# Rl Set Vertex Attribute

Rl Set Vertex Attribute

## Usage

``` r
rl_set_vertex_attribute(index, comp_size, type, normalized, stride, offset)
```

## Arguments

- index:

  A non-negative integer.

- comp_size:

  An integer.

- type:

  An integer.

- normalized:

  A logical.

- stride:

  An integer.

- offset:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  vao <- rl_load_vertex_array()
  rl_enable_vertex_array(vao)
  # Describe attribute 0: 3 floats, not normalized, stride 12 bytes, offset 0
  rl_set_vertex_attribute(0L, 3L, 5126L, FALSE, 12L, 0L)  # GL_FLOAT = 5126
  rl_disable_vertex_array()
  rl_unload_vertex_array(vao)
})
```
