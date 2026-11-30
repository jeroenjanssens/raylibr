#' Test if object is a bone_info
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `bone_info`, otherwise `FALSE`.
#'
#' @examples
#' is_bone_info("not a bone_info")
#'
#' @eval .family_seealso("is_bone_info")
#'
#' @export
is_bone_info <- function(x) {
  inherits(x, "bone_info")
}
