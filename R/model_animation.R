#' Test if object is a model_animation
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `model_animation`, otherwise `FALSE`.
#'
#' @examples
#' is_model_animation("not a model_animation")
#'
#' @eval .family_seealso("is_model_animation")
#'
#' @export
is_model_animation <- function(x) {
  inherits(x, "model_animation")
}
