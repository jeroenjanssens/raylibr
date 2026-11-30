#' Test if object is a mesh
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `mesh`, otherwise `FALSE`.
#'
#' @examples
#' is_mesh("not a mesh")
#'
#' @eval .family_seealso("is_mesh")
#'
#' @export
is_mesh <- function(x) {
  inherits(x, "mesh")
}
