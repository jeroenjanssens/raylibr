# CRAN asks that every function documents its return value, that examples
# can be run, and that they use only exported functions

# The help pages of the installed package, or of the source package when it
# is loaded with pkgload (e.g. by testthat::test_local())
help_pages <- function() {
  path <- find.package("raylibr")
  if (dir.exists(file.path(path, "man"))) tools::Rd_db(dir = path) else tools::Rd_db("raylibr")
}

example_code <- function(rd) {
  out <- character()
  con <- textConnection("out", "w", local = TRUE)
  tools::Rd2ex(rd, con)
  close(con)
  paste(out, collapse = "\n")
}

test_that("every help page of a function documents its return value", {
  db <- help_pages()
  skip_if(length(db) == 0, "help pages are not installed")
  missing <- character()
  for (name in names(db)) {
    rd <- db[[name]]
    tags <- vapply(rd, function(x) attr(x, "Rd_tag"), character(1))
    # Enums and other objects are documented with \format; the package page needs no \value
    if ("\\format" %in% tags || grepl("-package", name)) next
    if ("\\usage" %in% tags && !"\\value" %in% tags) missing <- c(missing, name)
  }
  expect_identical(missing, character())
})

test_that("examples are not disabled and use only exported functions", {
  db <- help_pages()
  skip_if(length(db) == 0, "help pages are not installed")
  examples <- vapply(db, example_code, character(1))
  expect_identical(names(examples)[grepl("if (FALSE)", examples, fixed = TRUE)], character())
  expect_identical(names(examples)[grepl(":::", examples, fixed = TRUE)], character())
  expect_identical(names(examples)[grepl("## Not run:", examples, fixed = TRUE)], character())
})
