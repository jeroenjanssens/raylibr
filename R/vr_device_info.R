#' Test if object is a vr_device_info
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `vr_device_info`, otherwise `FALSE`.
#'
#' @examples
#' is_vr_device_info("not a vr_device_info")
#'
#' @eval .family_seealso("is_vr_device_info")
#'
#' @export
is_vr_device_info <- function(x) {
  inherits(x, "vr_device_info")
}
