#' Test if object is a material
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `material`, otherwise `FALSE`.
#'
#' @examples
#' is_material("not a material")
#'
#' @eval .family_seealso("is_material")
#'
#' @export
is_material <- function(x) {
  inherits(x, "material")
}
