# BSD 3-Clause License
#
# Copyright (c) 2019, Michel Lang
# Copyright (c) 2026, Norwegian Veterinary Institute
# All rights reserved.
#
# The file has been imported from https://github.com/mllg/checkmate/
# Modifications
# - Included @details
# - Corrected to names in @templateVar
# - Wrote a short version of @return in stead of using template
# - Use @rdname assert_integer
# - generate the assert-function using
#    NVIcheckmate::makeAssertionFunction to include argument comment.
#
#' @title Check if an argument is a string
#'
#' @description
#' #' A string is defined as a scalar character vector.
#' To check for vectors of arbitrary length, see
#' \ifelse{html}{\code{\link[checkmate:checkCharacter]{checkmate::checkCharacter}}}{\code{checkmate::checkCharacter}}
#'
#' @templateVar fn Integer
#' @template x
#' @template na-handling
#' @template na.ok
#' @inheritParams assert_character
#' @template null.ok
#' @template checker

# #' @param any.missing [\code{logical(1)}]\cr
# #'     Are vectors with missing values allowed? Default is \code{TRUE}.
# #' @param all.missing [\code{logical(1)}]\cr
# #'     Are vectors with no non-missing values allowed? Default is \code{TRUE}.
# #'     Note that empty vectors do not have non-missing values.
# #' @param len [\code{integer(1)}]\cr
# #'     Exact expected length of \code{x}.
# #' @param min.len [\code{integer(1)}]\cr
# #'     Minimal length of \code{x}.
# #' @param max.len [\code{integer(1)}]\cr
# #'     Maximal length of \code{x}.
# #' @param unique [\code{logical(1)}]\cr
# #'     Must all values be unique? Default is \code{FALSE}.
#' @param n.chars [\code{integer(1)}]\cr
#'  Exact number of characters for each element of \code{x}.
#' @param min.chars [\code{integer(1)}]\cr
#'  Minimum number of characters for each element of \code{x}.
#' @param max.chars [\code{integer(1)}]\cr
#'  Maximum number of characters for each element of \code{x}.
#' @param pattern [\code{character(1L)}]\cr
#'  Regular expression as used in \code{\link[base:grep]{grepl}}.
#'  All non-missing elements of \code{x} must comply to this pattern.
#' @param fixed [\code{character(1)}]\cr
#'  Substring to detect in \code{x}. Will be used as \code{pattern} in \code{\link[base:grep]{grepl}}
#'  with option \code{fixed} set to \code{TRUE}.
#'  All non-missing elements of \code{x} must contain this substring.
#' @param ignore.case [\code{logical(1)}]\cr
#'  See \code{\link[base:grep]{grepl}}. Default is \code{FALSE}.
# #' @template sorted
# #' @param names [\code{character(1)}]\cr
# #'     Check for names. See \code{\link[checkmate:checkNamed]{check_named}} for possible values.
# #'     Default is \dQuote{any} which performs no check at all.
# #'     Note that you can use \code{\link[checkmate:checkSubset]{check_subset}} to check for a specific set of names.
# #' @template typed.missing
#' @template assert
#'

#' @return If the check is successful, the function
#'  \code{assert_string} return \code{x} invisibly.\cr
#'  If the check is not successful,
#'  \code{assert_string} throws an error message.
#'
#' @export
#' @rdname assert_string

#' @include makeAssertionFunction.R
assert_string = makeAssertionFunction(checkmate::checkString)
