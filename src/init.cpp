// Runs when R loads the package's library: Rcpp::compileAttributes() calls
// this from R_init_raylibr() in RcppExports.cpp, after registering the
// routines.

#include <Rcpp.h>
#include <R_ext/Rdynload.h>

// Only allow calls such as .Call(`_raylibr_foo`), not .Call("_raylibr_foo").
// CRAN checks for this. useDynLib()'s .forceSymbols argument does the same,
// but only exists in recent versions of R.
// [[Rcpp::init]]
void raylibr_force_symbols(DllInfo *dll) {
  R_forceSymbols(dll, TRUE);
}
