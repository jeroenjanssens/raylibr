# Rl Disable Vertex Attribute

Rl Disable Vertex Attribute

## Usage

``` r
rl_disable_vertex_attribute(index)
```

## Arguments

- index:

  A non-negative integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  rl_enable_vertex_attribute(0L)   # position attribute
  rl_disable_vertex_attribute(0L)
})
```
