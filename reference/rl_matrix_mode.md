# Rl Matrix Mode

Rl Matrix Mode

## Usage

``` r
rl_matrix_mode(mode)
```

## Arguments

- mode:

  An integer.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  # Switch to projection matrix, then back to modelview
  rl_matrix_mode(5889L)  # RL_PROJECTION
  rl_load_identity()
  rl_ortho(0.0, 400.0, 300.0, 0.0, -1.0, 1.0)
  rl_matrix_mode(5888L)  # RL_MODELVIEW
  rl_load_identity()
})
```
