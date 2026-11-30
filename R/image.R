#' Test if object is a image
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `image`, otherwise `FALSE`.
#'
#' @examples
#' is_image("not a image")
#'
#' @eval .family_seealso("is_image")
#'
#' @export
is_image <- function(x) {
  inherits(x, "image")
}
