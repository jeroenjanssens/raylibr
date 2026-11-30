# Rl Disable State Pointer

Rl Disable State Pointer

## Usage

``` r
rl_disable_state_pointer(vertex_attrib_type)
```

## Arguments

- vertex_attrib_type:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # Disables a fixed-function vertex array pointer (legacy OpenGL 1.x).
  # In OpenGL 3.3+ core profile this is a no-op.
  rl_disable_state_pointer(0L)
})
```
