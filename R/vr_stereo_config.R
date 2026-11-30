#' Test if object is a vr_stereo_config
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `vr_stereo_config`, otherwise `FALSE`.
#'
#' @examples
#' is_vr_stereo_config("not a vr_stereo_config")
#'
#' @eval .family_seealso("is_vr_stereo_config")
#'
#' @export
is_vr_stereo_config <- function(x) {
  inherits(x, "vr_stereo_config")
}
