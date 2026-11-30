#' Test if object is a music
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `music`, otherwise `FALSE`.
#'
#' @examples
#' is_music("not a music")
#'
#' @eval .family_seealso("is_music")
#'
#' @export
is_music <- function(x) {
  inherits(x, "music")
}
