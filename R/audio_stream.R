#' Test if object is a audio_stream
#'
#' @param x An object to test.
#'
#' @return `TRUE` if `x` is an object of class `audio_stream`, otherwise `FALSE`.
#'
#' @examples
#' is_audio_stream("not a audio_stream")
#'
#' @eval .family_seealso("is_audio_stream")
#'
#' @export
is_audio_stream <- function(x) {
  inherits(x, "audio_stream")
}
