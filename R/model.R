#' Test if object is a model
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `model`, otherwise `FALSE`.
#'
#' @examples
#' is_model("not a model")
#'
#' @eval .family_seealso("is_model")
#'
#' @export
is_model <- function(x) {
  inherits(x, "model")
}
