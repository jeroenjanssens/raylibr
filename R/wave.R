#' Test if object is a wave
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `wave`, otherwise `FALSE`.
#'
#' @examples
#' is_wave("not a wave")
#'
#' @eval .family_seealso("is_wave")
#'
#' @export
is_wave <- function(x) {
  inherits(x, "wave")
}
