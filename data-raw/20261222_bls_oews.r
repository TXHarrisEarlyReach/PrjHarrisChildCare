# Build Texas and Houston-area childcare-worker OEWS datasets from source CSV.

current_dir <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)
candidate_roots <- c(
  current_dir,
  normalizePath(file.path(current_dir, ".."), winslash = "/", mustWork = FALSE)
)
project_root <- Filter(function(path) {
  file.exists(file.path(path, "data-raw", "20261222_bls_oews.csv")) &&
    file.exists(file.path(path, "data-raw", "20261222_bls_cpi_may.csv"))
}, candidate_roots)[1]
if (is.na(project_root)) {
  stop("Could not locate the project root containing the OEWS and CPI source files.")
}

oews_file <- file.path(project_root, "data-raw", "20261222_bls_oews.csv")
cpi_file <- file.path(project_root, "data-raw", "20261222_bls_cpi_may.csv")
oews <- utils::read.csv(
  oews_file, stringsAsFactors = FALSE, colClasses = "character",
  check.names = FALSE, na.strings = c("", "NA")
)
cpi <- utils::read.csv(cpi_file, stringsAsFactors = FALSE)

if (!all(c("YEAR", "MONTH", "AREA", "AREA_TITLE", "AREA_TYPE", "STATE",
           "PRIM_STATE", "OCC_CODE", "OCC_TITLE", "I_GROUP", "TOT_EMP",
           "EMP_PRSE", "MEAN_PRSE", "SOURCE_YEAR", "SOURCE_WORKBOOK",
           "SOURCE_ARCHIVE", "SOURCE_URL") %in% names(oews))) {
  stop("The OEWS CSV is missing one or more required fields.")
}
if (!all(c("YEAR", "MONTH", "CPI_U_INDEX") %in% names(cpi))) {
  stop("The CPI source file is missing one or more required fields.")
}

parse_numeric <- function(x, field) {
  x <- trimws(gsub(",", "", x, fixed = TRUE))
  x[!nzchar(x)] <- NA_character_
  value <- suppressWarnings(as.numeric(x))
  invalid <- !is.na(x) & is.na(value)
  if (any(invalid)) {
    stop(sprintf("Unexpected non-numeric value in OEWS field %s: %s",
                 field, paste(unique(x[invalid]), collapse = ", ")))
  }
  value
}

cpi$YEAR <- as.integer(cpi$YEAR)
cpi$MONTH <- as.integer(cpi$MONTH)
cpi$CPI_U_INDEX <- as.numeric(cpi$CPI_U_INDEX)
if (anyDuplicated(cpi$YEAR) || any(cpi$MONTH != 5L) ||
    any(!is.finite(cpi$CPI_U_INDEX))) {
  stop("Expected one valid May CPI-U index for each year.")
}
base_cpi <- cpi$CPI_U_INDEX[cpi$YEAR == 2026L]
if (length(base_cpi) != 1L || base_cpi != 335.123) {
  stop("The May 2026 CPI-U base value is missing or has changed; verify the CPI source.")
}

oews$YEAR <- as.integer(oews$YEAR)
oews$MONTH <- suppressWarnings(as.integer(oews$MONTH))
group <- tolower(trimws(oews$I_GROUP))
# Source workbooks through 2018 do not provide I_GROUP; the extractor selected
# their cross-industry occupation table before combining the releases.
cross_industry <- (!is.na(group) & group == "cross-industry") |
  ((is.na(group) | group == "") & oews$YEAR <= 2018L)
occupation <- (oews$OCC_CODE == "39-9011") |
  (oews$YEAR == 1998L & oews$OCC_CODE == "68038" &
     tolower(oews$OCC_TITLE) == "child care workers")
oews <- oews[occupation & cross_industry, , drop = FALSE]
if (!nrow(oews)) {
  stop("No Childcare Workers cross-industry observations found in the OEWS CSV.")
}

make_wage_dataset <- function(source_rows) {
  source_rows <- source_rows[order(source_rows$YEAR), , drop = FALSE]
  cpi_index <- match(source_rows$YEAR, cpi$YEAR)
  if (anyNA(cpi_index)) {
    stop("The CPI lookup does not cover every OEWS estimate year.")
  }

  result <- data.frame(
    year = source_rows$YEAR,
    release_month = source_rows$MONTH,
    area_code = source_rows$AREA,
    area_title = source_rows$AREA_TITLE,
    area_type = source_rows$AREA_TYPE,
    prim_state = source_rows$PRIM_STATE,
    state = source_rows$STATE,
    occupation_code = source_rows$OCC_CODE,
    occupation_title = source_rows$OCC_TITLE,
    total_employment = parse_numeric(source_rows$TOT_EMP, "TOT_EMP"),
    employment_prse_pct = parse_numeric(source_rows$EMP_PRSE, "EMP_PRSE"),
    mean_wage_prse_pct = parse_numeric(source_rows$MEAN_PRSE, "MEAN_PRSE"),
    cpi_u_index_may = cpi$CPI_U_INDEX[cpi_index],
    cpi_u_index_may_2026 = rep(base_cpi, nrow(source_rows)),
    cpi_adjustment_factor = base_cpi / cpi$CPI_U_INDEX[cpi_index],
    source_release_year = as.integer(source_rows$SOURCE_YEAR),
    source_workbook = source_rows$SOURCE_WORKBOOK,
    source_archive = source_rows$SOURCE_ARCHIVE,
    source_url = source_rows$SOURCE_URL,
    stringsAsFactors = FALSE
  )

  wage_fields <- c(
    hourly_mean = "H_MEAN",
    hourly_median = "H_MEDIAN",
    hourly_pct10 = "H_PCT10",
    hourly_pct25 = "H_PCT25",
    hourly_pct75 = "H_PCT75",
    hourly_pct90 = "H_PCT90",
    annual_mean = "A_MEAN",
    annual_median = "A_MEDIAN",
    annual_pct10 = "A_PCT10",
    annual_pct25 = "A_PCT25",
    annual_pct75 = "A_PCT75",
    annual_pct90 = "A_PCT90"
  )
  missing_fields <- setdiff(unname(wage_fields), names(source_rows))
  if (length(missing_fields)) {
    stop(sprintf("OEWS CSV is missing wage fields: %s",
                 paste(missing_fields, collapse = ", ")))
  }
  for (field_name in names(wage_fields)) {
    nominal_name <- paste0(field_name, "_nominal")
    real_name <- paste0(field_name, "_2026_dollars")
    result[[nominal_name]] <- parse_numeric(
      source_rows[[wage_fields[[field_name]]]], wage_fields[[field_name]]
    )
    result[[real_name]] <- result[[nominal_name]] *
      result$cpi_adjustment_factor
  }
  result
}

state_rows <- oews[
  oews$AREA_TYPE == "2" & oews$AREA == "48" &
    (oews$AREA_TITLE == "Texas" | oews$STATE == "Texas"),
  , drop = FALSE
]
state_rows <- state_rows[
  is.na(state_rows$MONTH) | state_rows$MONTH == 5L,
  , drop = FALSE
]
if (nrow(state_rows) != 28L || anyDuplicated(state_rows$YEAR) ||
    !identical(sort(state_rows$YEAR), 1998:2025)) {
  stop("Expected one Texas state estimate for each year from 1998 through 2025.")
}
bls_oews_texas_childcare_wages <- make_wage_dataset(state_rows)

houston_rows <- oews[
  oews$AREA_TYPE == "4" & oews$AREA == "26420" &
    oews$PRIM_STATE == "TX" & oews$MONTH == 5L,
  , drop = FALSE
]
houston_rows <- houston_rows[order(houston_rows$YEAR), , drop = FALSE]
expected_houston_titles <- c(
  "Houston-The Woodlands-Sugar Land, TX",
  "Houston-The Woodlands-Sugar Land, TX",
  "Houston-Pasadena-The Woodlands, TX",
  "Houston-Pasadena-The Woodlands, TX"
)
if (nrow(houston_rows) != 4L ||
    !identical(houston_rows$YEAR, 2022:2025) ||
    !identical(houston_rows$AREA_TITLE, expected_houston_titles)) {
  stop("Expected the four documented Houston MSA estimates for 2022-2025.")
}
bls_oews_houston_msa_childcare_wages <- make_wage_dataset(houston_rows)

data_dir <- file.path(project_root, "data")
dir.create(data_dir, showWarnings = FALSE, recursive = TRUE)
save(
  bls_oews_texas_childcare_wages,
  file = file.path(data_dir, "bls_oews_texas_childcare_wages.rda"),
  compress = "xz"
)
save(
  bls_oews_houston_msa_childcare_wages,
  file = file.path(data_dir, "bls_oews_houston_msa_childcare_wages.rda"),
  compress = "xz"
)

message(sprintf(
  "Wrote %d Texas and %d Houston MSA OEWS observations to data/.",
  nrow(bls_oews_texas_childcare_wages),
  nrow(bls_oews_houston_msa_childcare_wages)
))
