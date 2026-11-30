# Rl Get Matrix Projection

Rl Get Matrix Projection

## Usage

``` r
rl_get_matrix_projection()
```

## Value

A 4 x 4 numeric matrix: the current projection matrix from the rlgl
internal state.

## Examples

``` r
with_window({
  rl_get_matrix_projection()
})
#>          [,1]         [,2] [,3] [,4]
#> [1,] 0.003125  0.000000000    0   -1
#> [2,] 0.000000 -0.004166667    0    1
#> [3,] 0.000000  0.000000000   -2   -1
#> [4,] 0.000000  0.000000000    0    1
```
