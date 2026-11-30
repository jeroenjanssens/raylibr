#!/usr/bin/env Rscript
# Run the hand-written examples in data-raw/examples/, each in a fresh R
# process with RAYLIBR_GL=true, and report the ones that fail, take longer
# than 5 seconds, or leave something behind (an open window, files in the
# working directory, a changed working directory, a locked GUI).
#
# Run from the package root, after installing the package:
#   Rscript data-raw/check_examples.R            # all examples
#   Rscript data-raw/check_examples.R draw_text  # some examples
#
# Examples whose guard is false in a non-interactive session, such as
# interactive(), are only parsed.

args <- commandArgs(trailingOnly = TRUE)
files <- if (length(args)) {
  file.path("data-raw/examples", paste0(sub("\\.R$", "", args), ".R"))
} else {
  list.files("data-raw/examples", pattern = "\\.R$", full.names = TRUE)
}

read_example_code <- function(path) {
  ex <- readLines(path)
  if (grepl("^# same as: ", ex[1])) {
    return(read_example_code(file.path(dirname(path), paste0(sub("^# same as: ", "", ex[1]), ".R"))))
  }
  guard <- "TRUE"
  if (grepl("^# examplesIf: ", ex[1])) {
    guard <- sub("^# examplesIf: ", "", ex[1])
    ex <- ex[-1]
  }
  list(guard = guard, code = ex)
}

results <- data.frame(name = character(), status = character(), seconds = numeric(), detail = character())

for (path in files) {
  name <- sub("\\.R$", "", basename(path))
  ex <- read_example_code(path)
  parsed <- tryCatch({ parse(text = ex$code); TRUE }, error = function(e) conditionMessage(e))
  if (!isTRUE(parsed)) {
    results[nrow(results) + 1, ] <- list(name, "PARSE", NA, parsed)
    next
  }
  workdir <- tempfile("example-")
  dir.create(workdir)
  script <- tempfile(fileext = ".R")
  writeLines(c(
    "library(raylibr)",
    paste0("setwd(", deparse(workdir), ")"),
    "wd <- getwd()",
    paste0("if (", ex$guard, ") withAutoprint({"),
    ex$code,
    "})",
    "problems <- character()",
    "if (is_window_ready()) problems <- c(problems, 'window left open')",
    "if (!identical(getwd(), wd)) problems <- c(problems, 'working directory changed')",
    "if (gui_is_locked()) problems <- c(problems, 'GUI left locked')",
    "if (gui_get_state() != 0L) problems <- c(problems, 'GUI state changed')",
    "files <- setdiff(list.files(wd, all.files = TRUE, no.. = TRUE), c('.Rhistory', 'Rplots.pdf'))",
    "if (length(files)) problems <- c(problems, paste('files written:', paste(files, collapse = ', ')))",
    "if (length(problems)) { cat('LEFTOVER:', paste(problems, collapse = '; '), '\\n'); quit(status = 3) }"
  ), script)
  out <- tempfile()
  start <- Sys.time()
  status <- suppressWarnings(system2(
    file.path(R.home("bin"), "Rscript"), c("--vanilla", shQuote(script)),
    stdout = out, stderr = out, timeout = 60,
    env = c("RAYLIBR_GL=true", paste0("R_LIBS=", paste(.libPaths(), collapse = .Platform$path.sep)))
  ))
  seconds <- as.numeric(difftime(Sys.time(), start, units = "secs"))
  log <- readLines(out, warn = FALSE)
  log <- log[!grepl("^INFO:", log)]
  status_text <- if (status == 124) "TIMEOUT" else if (status == 3) "LEFTOVER" else if (status != 0) "FAIL" else if (seconds > 5) "SLOW" else "OK"
  detail <- if (status_text == "OK") "" else paste(utils::tail(log, 8), collapse = "\n    ")
  results[nrow(results) + 1, ] <- list(name, status_text, round(seconds, 1), detail)
  cat(sprintf("%-45s %-8s %5.1fs\n", name, status_text, seconds))
  if (status_text != "OK") cat("    ", detail, "\n", sep = "")
}

cat("\n")
print(table(results$status))
if (any(results$status != "OK")) quit(status = 1)
