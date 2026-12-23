# Extract Texas Childcare Workers from downloaded BLS OEWS archives.
#
# Usage: Rscript data-raw/20261222_bls_oews_download.r archive.zip ...
# This extractor handles the 1998-2025 state archives and the 2022-2025
# metro archives. Download archives from https://www.bls.gov/oes/tables.htm.
# This script processes supplied archives; it does not download the ZIP files.

archives <- commandArgs(trailingOnly = TRUE)
if (!length(archives)) {
  stop("Provide one or more BLS state or metro ZIP archives.")
}
if (!requireNamespace("readxl", quietly = TRUE)) {
  stop("The readxl package is required.")
}

file_info <- data.frame(
  path = normalizePath(archives, mustWork = TRUE),
  name = basename(archives),
  stringsAsFactors = FALSE
)
if (anyDuplicated(file_info$name)) {
  stop("Archive filenames must be unique.")
}
valid_name <- grepl("^(oes(98|99|00|01|02)st|oes[mn](0[3-9]|1[0-9]|2[0-5])st|oesm2[2-5]ma)\\.zip$",
                    file_info$name, ignore.case = TRUE)
if (any(!valid_name)) {
  stop("Unsupported archive name; see the script header for supported releases.")
}
file_info$name <- tolower(file_info$name)
file_info$kind <- ifelse(grepl("ma\\.zip$", file_info$name), "ma", "st")
file_info$month <- ifelse(grepl("^oesm", file_info$name), 5L,
                          ifelse(grepl("^oesn", file_info$name), 11L, NA_integer_))
digits <- sub("^oes[mn]?(\\d\\d)(st|ma)\\.zip$", "\\1", file_info$name)
file_info$year <- ifelse(digits %in% c("98", "99"), 1900L + as.integer(digits),
                         2000L + as.integer(digits))

extract_archive <- function(path, name, year, month, kind) {
  listing <- utils::unzip(path, list = TRUE)$Name
  pattern <- if (kind == "st") "(^|/)state[^/]*\\.xlsx?$" else
    sprintf("(^|/)(MSA|BOS)_M%d_dl\\.xlsx$", year)
  workbooks <- listing[grepl(pattern, listing, ignore.case = TRUE)]
  expected <- if (kind == "st") 1L else 2L
  if (length(workbooks) != expected) {
    stop(sprintf("%s: expected %d data workbooks, found %d.",
                 name, expected, length(workbooks)))
  }

  temp_dir <- tempfile("bls-oews-")
  dir.create(temp_dir)
  on.exit(unlink(temp_dir, recursive = TRUE), add = TRUE)
  utils::unzip(path, files = workbooks, exdir = temp_dir)

  rows <- lapply(workbooks, function(workbook) {
    skip <- if (year == 1998L) 40L else if (year == 1999L) 42L else
      if (year == 2000L) 41L else 0L
    data <- readxl::read_excel(file.path(temp_dir, workbook),
                               skip = skip, col_types = "text")
    names(data) <- toupper(names(data))
    names(data)[names(data) == "OCC_TITL"] <- "OCC_TITLE"
    names(data) <- sub("^([HA])_WPCT", "\\1_PCT", names(data))
    names(data)[names(data) == "YEAR"] <- "SOURCE_YEAR"
    required <- c("AREA", "OCC_CODE", "OCC_TITLE", "H_MEAN", "H_MEDIAN")
    if (!all(required %in% names(data))) {
      stop(sprintf("%s: missing required workbook fields.", workbook))
    }
    if (!"AREA_TITLE" %in% names(data)) data$AREA_TITLE <- data$STATE
    if (!"AREA_TYPE" %in% names(data)) data$AREA_TYPE <- "2"
    if (!"PRIM_STATE" %in% names(data)) {
      data$PRIM_STATE <- if ("ST" %in% names(data)) data$ST else NA_character_
    }
    texas <- data$PRIM_STATE == "TX" | data$AREA_TITLE == "Texas" |
      grepl("\\bTX\\b", data$AREA_TITLE)
    texas[is.na(texas)] <- FALSE
    cross_industry <- if ("I_GROUP" %in% names(data)) {
      !is.na(data$I_GROUP) & tolower(data$I_GROUP) == "cross-industry"
    } else {
      rep(TRUE, nrow(data))
    }
    occupation <- if (year == 1998L) {
      data$OCC_CODE == "68038" & tolower(data$OCC_TITLE) == "child care workers"
    } else {
      data$OCC_CODE == "39-9011"
    }
    selected <- texas & !is.na(occupation) & occupation & cross_industry
    result <- as.data.frame(data[selected, ], stringsAsFactors = FALSE)
    result$SOURCE_WORKBOOK <- rep(basename(workbook), nrow(result))
    result
  })
  result <- do.call(rbind, rows)
  if (!nrow(result)) {
    stop(sprintf("%s: no Texas Childcare Workers estimates found.", name))
  }
  result$YEAR <- year
  result$MONTH <- month
  result$SOURCE_ARCHIVE <- name
  result$SOURCE_URL <- paste0(
    "https://www.bls.gov/oes/special-requests/", name
  )
  result
}

results <- lapply(seq_len(nrow(file_info)), function(i) {
  extract_archive(file_info$path[i], file_info$name[i],
                  file_info$year[i], file_info$month[i], file_info$kind[i])
})
columns <- unique(unlist(lapply(results, names)))
results <- lapply(results, function(x) {
  for (column in setdiff(columns, names(x))) x[[column]] <- NA_character_
  x[, columns, drop = FALSE]
})
data <- do.call(rbind, results)
data <- data[order(data$YEAR, data$AREA_TYPE, data$AREA_TITLE), ]
data <- data[, c("YEAR", "MONTH", "AREA", "AREA_TITLE", "AREA_TYPE",
                 setdiff(names(data), c("YEAR", "MONTH", "AREA",
                                        "AREA_TITLE", "AREA_TYPE")))]
rownames(data) <- NULL

output <- file.path("data-raw", "20261222_bls_oews.csv")
utils::write.csv(data, output, row.names = FALSE, na = "", fileEncoding = "UTF-8")
message(sprintf("Wrote %d estimates to %s.", nrow(data), output))
message("Coverage is limited to the archives supplied; check it before analysis.")
