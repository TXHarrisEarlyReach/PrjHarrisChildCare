args <- commandArgs(trailingOnly = TRUE)
if (length(args) > 1L || (length(args) == 1L && args != "--check")) {
  stop("Usage: Rscript pkgdown/sync-authors.R [--check]")
}
check <- length(args) == 1L
authors <- yaml::read_yaml("pkgdown/authors.yml")$authors
if (!is.list(authors) || !length(authors) || anyDuplicated(names(authors))) {
  stop("pkgdown/authors.yml must contain uniquely named authors.")
}

scalar <- function(x) is.character(x) && length(x) == 1L && nzchar(x)
for (name in names(authors)) {
  author <- authors[[name]]
  allowed <- c("given", "family", "affiliation", "orcid", "href", "email",
               "maintainer")
  if (!is.list(author) || any(!names(author) %in% allowed) ||
      !all(vapply(author[c("given", "family", "affiliation")], scalar, logical(1))) ||
      !identical(name, paste(author$given, author$family)) ||
      (!is.null(author$orcid) &&
       (!scalar(author$orcid) ||
        !grepl("^[0-9]{4}(-[0-9]{4}){2}-[0-9]{3}[0-9X]$", author$orcid))) ||
      (!is.null(author$href) &&
       (!scalar(author$href) || !grepl("^https://", author$href))) ||
      (!is.null(author$email) && !scalar(author$email)) ||
      (!is.null(author$maintainer) &&
       (!is.logical(author$maintainer) || length(author$maintainer) != 1L ||
        is.na(author$maintainer)))) {
    stop(sprintf("Invalid author details for %s.", name))
  }
}
families <- vapply(authors, `[[`, character(1), "family")
if (!identical(order(families), seq_along(authors))) {
  stop("Authors must be ordered alphabetically by family name.")
}
maintainers <- vapply(authors, function(x) isTRUE(x$maintainer), logical(1))
if (sum(maintainers) != 1L ||
    !scalar(authors[[which(maintainers)]]$email)) {
  stop("Exactly one maintainer with an email address is required.")
}

quote_r <- function(x) encodeString(x, quote = '"')
person_lines <- vapply(seq_along(authors), function(i) {
  author <- authors[[i]]
  role <- if (isTRUE(author$maintainer)) 'c("aut", "cre")' else '"aut"'
  email <- if (is.null(author$email)) "" else
    paste0(", email = ", quote_r(author$email))
  orcid <- if (is.null(author$orcid)) "" else
    paste0("ORCID = ", quote_r(author$orcid), ", ")
  paste0(
    "    person(", quote_r(author$given), ", ", quote_r(author$family),
    email, ", role = ", role, ", comment = c(", orcid,
    "affiliation = ", quote_r(author$affiliation), "))",
    if (i < length(authors)) "," else ")"
  )
}, character(1))

description <- readLines("DESCRIPTION", warn = FALSE)
start <- which(startsWith(description, "Authors@R:"))
end <- which(startsWith(description, "Description:"))
if (length(start) != 1L || length(end) != 1L || end <= start) {
  stop("DESCRIPTION must contain Authors@R followed by Description.")
}
new_description <- c(
  head(description, start - 1L), "Authors@R: c(", person_lines,
  description[seq.int(end, length(description))]
)

display <- lapply(authors, function(author) {
  if (is.null(author$href)) NULL else list(href = author$href)
})
display <- display[!vapply(display, is.null, logical(1))]
generated <- strsplit(yaml::as.yaml(list(authors = display)),
                      "\n", fixed = TRUE)[[1]]

config <- readLines("_pkgdown.yml", warn = FALSE)
begin <- which(config == "# BEGIN generated author configuration")
finish <- which(config == "# END generated author configuration")
if (length(begin) != 1L || length(finish) != 1L || finish <= begin) {
  stop("_pkgdown.yml must contain the generated author configuration markers.")
}
new_config <- c(
  head(config, begin), generated, config[seq.int(finish, length(config))]
)

update <- function(path, old, new) {
  if (!identical(old, new)) {
    if (check) stop(sprintf("%s is out of sync with pkgdown/authors.yml.", path))
    writeLines(new, path, useBytes = TRUE)
  }
}
update("DESCRIPTION", description, new_description)
update("_pkgdown.yml", config, new_config)
