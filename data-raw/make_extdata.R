#!/usr/bin/env Rscript
# Create the small files in inst/extdata that the examples use, so the
# examples run without downloading anything.
# Run from the package root: Rscript data-raw/make_extdata.R

# beep.wav: a quarter of a second of a 440 Hz sine tone with a short fade in
# and out, 16-bit mono PCM at 22050 Hz
write_wav <- function(path, samples, sample_rate) {
  data <- as.integer(round(samples * 32767))
  con <- file(path, "wb")
  on.exit(close(con))
  n_bytes <- length(data) * 2L
  writeChar("RIFF", con, eos = NULL)
  writeBin(36L + n_bytes, con, size = 4, endian = "little")
  writeChar("WAVEfmt ", con, eos = NULL)
  writeBin(16L, con, size = 4, endian = "little")          # fmt chunk size
  writeBin(1L, con, size = 2, endian = "little")           # PCM
  writeBin(1L, con, size = 2, endian = "little")           # mono
  writeBin(sample_rate, con, size = 4, endian = "little")
  writeBin(sample_rate * 2L, con, size = 4, endian = "little") # byte rate
  writeBin(2L, con, size = 2, endian = "little")           # block align
  writeBin(16L, con, size = 2, endian = "little")          # bits per sample
  writeChar("data", con, eos = NULL)
  writeBin(n_bytes, con, size = 4, endian = "little")
  writeBin(data, con, size = 2, endian = "little")
}

sample_rate <- 22050L
t <- seq(0, 0.25, length.out = sample_rate / 4)
fade <- pmin(1, t / 0.01, (0.25 - t) / 0.05)
write_wav("inst/extdata/beep.wav", 0.5 * sin(2 * pi * 440 * t) * fade, sample_rate)
