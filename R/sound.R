#' Test if object is a sound
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `sound`, otherwise `FALSE`.
#'
#' @examples
#' is_sound("not a sound")
#'
#' @eval .family_seealso("is_sound")
#'
#' @export
is_sound <- function(x) {
  inherits(x, "sound")
}
