# library(NVIcheckmate)
library(testthat)

test_that("No error for assert_character", {

  expect_identical(
    assert_string(x = "Tomato",
                     min.chars = 1, max.chars = 20),
    "Tomato")
})

test_that("Make error for assert_character", {
  linewidth <- options("width")
  options(width = 80)

  expect_error(
    assert_string(min.chars = 1, max.chars = 5),
    regexp = "is missing, with no default")

  expect_error(
    assert_string(x = "Tomato",
                     min.chars = 1, max.chars = 5),
    regexp = "All elements must have at most 5 characters")

  expect_error(
    assert_string(x = "Tomato",
                     min.chars = 1, max.chars = 5,
                     comment = "Vegetables must have at most 5 characters"),
    regexp = "Vegetables must have at most 5 characters")

  expect_error(
    assert_string(x = c("Tomato", "Potato"),
                     min.chars = 1, max.chars = 20),
    regexp = "failed: Must have length 1.")

  expect_error(
    assert_string(x = c("Potato"),
                     min.chars = 1, max.chars = 20,
                     ignore.case = TRUE, pattern = "mato"),
    regexp = "Must comply to pattern 'mato'")

  options(width = unlist(linewidth))
})
