test_that("compiled routines can only be called through their symbols", {
  symbol <- get("_raylibr_is_web_impl", asNamespace("raylibr"))
  expect_type(.Call(symbol), "logical")
  expect_error(.Call("_raylibr_is_web_impl", PACKAGE = "raylibr"))
})
