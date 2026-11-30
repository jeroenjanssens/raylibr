# Rl Set Matrix Modelview

Rl Set Matrix Modelview

## Usage

``` r
rl_set_matrix_modelview(view)
```

## Arguments

- view:

  A 4x4 numeric matrix.

## Value

No return value, called for side effects.

## Examples

``` r
with_window({
  saved <- rl_get_matrix_modelview()
  rl_set_matrix_modelview(matrix_identity())
  rl_set_matrix_modelview(saved)
})
```
