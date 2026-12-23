library(testthat)

root <- normalizePath(".", winslash = "/", mustWork = TRUE)
authors <- yaml::read_yaml(file.path(root, "pkgdown", "authors.yml"))$authors
rscript <- file.path(R.home("bin"), "Rscript")
sync <- file.path(root, "pkgdown", "sync-authors.R")

test_that("author synchronization detects metadata drift", {
  work <- withr::local_tempdir()
  dir.create(file.path(work, "pkgdown"))
  expect_true(file.copy(file.path(root, "DESCRIPTION"), work))
  expect_true(file.copy(file.path(root, "_pkgdown.yml"), work))
  expect_true(file.copy(file.path(root, "pkgdown", "authors.yml"),
                        file.path(work, "pkgdown")))
  withr::local_dir(work)
  run_check <- function() {
    suppressWarnings(system2(rscript, c(shQuote(sync), "--check"),
                             stdout = TRUE, stderr = TRUE))
  }
  expect_null(attr(run_check(), "status"))
  description <- readLines("DESCRIPTION")
  writeLines(sub("Georgia State University", "University of Houston", description),
             "DESCRIPTION")
  expect_match(paste(run_check(), collapse = "\n"), "DESCRIPTION is out of sync")
  writeLines(description, "DESCRIPTION")
  config <- readLines("_pkgdown.yml")
  writeLines(sub("https://willafriedman.com/", "https://example.com/", config,
                 fixed = TRUE), "_pkgdown.yml")
  expect_match(paste(run_check(), collapse = "\n"), "_pkgdown.yml is out of sync")
})

test_that("the existing authors page displays ordered links and citation", {
  page <- xml2::read_html(file.path(root, "docs", "authors.html"))
  items <- xml2::xml_find_all(page, "//main//ul[contains(@class, 'list-unstyled')]/li")
  displayed <- trimws(xml2::xml_text(xml2::xml_find_first(items, ".//strong")))
  expect_identical(displayed, names(authors))
  expect_match(xml2::xml_text(xml2::xml_find_first(page, "//main//h1")), "UH-ER team")
  expect_length(xml2::xml_find_all(page, "//h2[@id='citation']"), 1L)
  expect_length(xml2::xml_find_all(
    page, "//nav//a[@href='authors.html' and text()='UH-ER team']"
  ), 1L)

  for (i in seq_along(authors)) {
    author <- authors[[i]]
    if (!is.null(author$href)) {
      expect_identical(xml2::xml_attr(
        xml2::xml_find_first(items[[i]], ".//strong/a"), "href"
      ), author$href, info = names(authors)[i])
    }
    if (!is.null(author$orcid)) {
      expect_identical(xml2::xml_attr(
        xml2::xml_find_first(items[[i]], ".//a[@aria-label='ORCID']"), "href"
      ), paste0("https://orcid.org/", author$orcid), info = names(authors)[i])
    }
  }
  expect_match(xml2::xml_text(items[[which(names(authors) == "Elaine Liu")]]),
               "Georgia State University")
})

test_that("the homepage and footers do not list individual team members", {
  pages <- list.files(file.path(root, "docs"), pattern = "\\.html$",
                      recursive = TRUE, full.names = TRUE)
  expect_true(length(pages) > 0L)
  for (file in pages) {
    page <- xml2::read_html(file)
    footer <- xml2::xml_find_first(page, "//footer//div[contains(@class, 'pkgdown-footer-left')]")
    expect_identical(trimws(xml2::xml_text(footer)), "UH-ER team", info = file)
  }
  home <- xml2::read_html(file.path(root, "docs", "index.html"))
  sidebar <- xml2::xml_text(xml2::xml_find_first(home, "//aside"))
  for (name in names(authors)) {
    expect_false(grepl(name, sidebar, fixed = TRUE), info = name)
  }
  expect_length(xml2::xml_find_all(
    home, "//nav//a[@href='authors.html' and text()='UH-ER team']"
  ), 1L)
})
