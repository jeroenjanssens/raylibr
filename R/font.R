#' Test if object is a font
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `font`, otherwise `FALSE`.
#'
#' @examples
#' is_font("not a font")
#'
#' @eval .family_seealso("is_font")
#'
#' @export
is_font <- function(x) {
  inherits(x, "font")
}
