# texaslmi_qcew_panel_quarter_establishmentswages
#' Quarterly Texas LMI QCEW Panel for Harris County Child Care
#'
#' @description
#' Quarterly Harris County QCEW observations for NAICS 624410,
#' "Child Care Services," from the Texas Labor Market Information (Texas LMI)
#' QCEW report. Each row is one quarter. The source workbook contains 292 rows
#' covering 1990 Q1 through 2026 Q2 across two overlapping ownership selections;
#' this cleaned panel retains only the 146 "Total All" rows.
#'
#' Establishments and firms are employer counts; average employment and monthly
#' employment measures describe covered jobs, average weekly wage is a wage
#' measure, and total wages is the quarterly wage total. These measures do not
#' measure child-care capacity, enrollment, utilization, prices, quality, or
#' the number of children served. QCEW does not capture every informal or
#' self-employed provider or worker.
#'
#' @name texaslmi_qcew_panel_quarter_establishmentswages
#' @aliases texaslmi_qcew_panel_quarter_establishmentswages
#'
#' @format A data frame with 146 rows and 13 variables:
#' \describe{
#'   \item{year}{Calendar year, stored as text.}
#'   \item{period}{Quarter code, stored as text: "01" through "04".}
#'   \item{quarter_number}{Integer quarter number, 1 through 4.}
#'   \item{area}{Texas LMI area name; Harris in all rows.}
#'   \item{area_number}{Texas LMI area identifier, stored as text.}
#'   \item{industry_code}{NAICS code, stored as text: "624410".}
#'   \item{industry}{Industry title: "Child Care Services".}
#'   \item{level}{NAICS detail level, stored as text.}
#'   \item{establishments}{Quarterly number of employer establishments.}
#'   \item{firms}{Quarterly number of firms.}
#'   \item{average_employment}{Average employment across the quarter.}
#'   \item{average_weekly_wage}{Average weekly wage in dollars.}
#'   \item{total_wages}{Total wages for the quarter in dollars.}
#' }
#'
#' @details
#' The source workbook also reports a "Private" series. "Private" and
#' "Total All" overlap in coverage because "Total All" is an all-ownership
#' aggregate that includes private employers. The cleaned panel keeps only
#' "Total All" and omits "Private" so the same child care industry coverage is
#' not duplicated. "Private" and "Total All" may have different values in
#' individual observations, but they are not retained as two additive groups.
#' The final datasets therefore have no ownership variable, and
#' `hierarchical_ordering` is excluded because it is a Texas LMI display/sort
#' field with no employment or wage interpretation.
#'
#' QCEW collection and aggregation:
#' \describe{
#'   \item{establishments}{An establishment is a single physical worksite or
#'     economic unit at a particular location. State unemployment-insurance
#'     programs collect employer reports showing establishment units, and
#'     BLS/Texas compile those records for county and industry tabulations.
#'     This variable is not the same as the number of firms.}
#'   \item{firms}{A firm is the legal or business entity that can own or operate
#'     one or more establishments. One firm may therefore contribute several
#'     establishments to the establishment count.}
#'   \item{month_employment}{For each month, covered employers report employment
#'     for the pay period that includes the 12th of the month. The state
#'     unemployment-insurance system provides the establishment reports to
#'     QCEW, which assigns establishments to county and NAICS industry and
#'     sums qualifying employer reports. This is a point-in-time employment
#'     count, not an annual total or person-count across the whole quarter.}
#'   \item{average_employment}{The quarterly average of the three reported
#'     monthly employment counts: (Month 1 + Month 2 + Month 3) / 3.}
#'   \item{average_weekly_wage}{Quarterly total wages divided by average
#'     employment and by 13 weeks, with source figures presented in dollars;
#'     this is a wage estimate derived from covered quarterly wages and
#'     employment.}
#'   \item{total_wages}{Wages and reported compensation paid to covered
#'     employees during the quarter, aggregated from employer unemployment-
#'     insurance reports and tabulated by county and industry.}
#' }
#'
#' @source
#' Texas Labor Market Information (Texas LMI) QCEW report:
#' \url{https://texaslmi.com/LMIbyCategory/QCEW}. Downloaded as
#' `data-raw/20261222_texaslmi_qcew.xlsx` on 2026-12-22. The workbook is a
#' Harris County, NAICS 624410, child care services report. Its values are
#' snapshot observations and may be revised by Texas LMI.
#'
#' Variable provenance:
#' \describe{
#'   \item{year, period}{Directly from the QCEW workbook's Year and Period
#'     fields.}
#'   \item{quarter_number}{Derived from Period; 01-04 becomes 1-4.}
#'   \item{area, area_number}{Directly from the QCEW workbook's Harris County
#'     area fields.}
#'   \item{industry_code, industry, level}{Directly from the QCEW workbook's
#'     NAICS 624410 selection metadata. The NAICS definition is documented at
#'     \url{https://www.census.gov/naics/?input=624410&year=2022&details=624410}.}
#'   \item{establishments, firms, average_employment,
#'     average_weekly_wage, total_wages}{Directly from the corresponding QCEW
#'     workbook fields. They are not combined with OEWS, LAUS, CES, projections,
#'     staffing patterns, or any other Texas LMI product.}
#' }
#'
#' @references
#' Texas LMI QCEW: \url{https://texaslmi.com/LMIbyCategory/QCEW}.
#' Texas LMI homepage: \url{https://texaslmi.com/}.
#' U.S. Bureau of Labor Statistics QCEW overview: \url{https://www.bls.gov/cew/overview.htm}.
#' 2022 NAICS 624410: \url{https://www.census.gov/naics/?input=624410&year=2022&details=624410}.
#' 2022 NAICS Manual: \url{https://www.census.gov/naics/reference_files_tools/2022_NAICS_Manual.pdf}.
#'
#' @examples
#' head(texaslmi_qcew_panel_quarter_establishmentswages)
#'
NULL

# texaslmi_qcew_panel_month_employment
#' Monthly Texas LMI QCEW Employment Panel for Harris County Child Care
#'
#' @description
#' Monthly Harris County QCEW employment observations for NAICS 624410,
#' "Child Care Services," derived from the Texas LMI quarterly export. Each
#' source quarter is expanded to the three months represented by the quarter,
#' producing 438 rows: 146 retained "Total All" quarterly rows multiplied by
#' three months.
#'
#' The employment values are covered-employer monthly employment observations.
#' They do not measure child-care capacity, enrollment, utilization, prices,
#' quality, or the number of children served, and they do not capture every
#' informal or self-employed provider or worker.
#'
#' @name texaslmi_qcew_panel_month_employment
#' @aliases texaslmi_qcew_panel_month_employment
#'
#' @format A data frame with 438 rows and 12 variables:
#' \describe{
#'   \item{year}{Calendar year, stored as text.}
#'   \item{period}{Quarter code, stored as text: "01" through "04".}
#'   \item{quarter_number}{Integer quarter number, 1 through 4.}
#'   \item{month_of_year}{Integer calendar month number, 1 through 12.}
#'   \item{calendar_month_name}{Calendar month name, for example "January".}
#'   \item{month_in_quarter}{Month position within the quarter, 1 through 3.}
#'   \item{area}{Texas LMI area name; Harris in all rows.}
#'   \item{area_number}{Texas LMI area identifier, stored as text.}
#'   \item{industry_code}{NAICS code, stored as text: "624410".}
#'   \item{industry}{Industry title: "Child Care Services".}
#'   \item{level}{NAICS detail level, stored as text.}
#'   \item{month_employment}{Employment for the represented calendar month.}
#' }
#'
#' @details
#' Month 1, Month 2, and Month 3 employment are matched to the calendar months
#' within each retained source quarter. The cleaned panel contains 438 monthly
#' observations for "Total All" only. The source's overlapping "Private" series
#' is omitted rather than duplicated or summed. The final monthly panel has no
#' ownership variable, and `hierarchical_ordering` is excluded as a non-analytic
#' Texas LMI display/sort field.
#'
#' QCEW monthly employment collection:
#' Covered employers report employment information through state
#' unemployment-insurance reports for the pay period that includes the 12th of
#' each month. Texas/state records are submitted to the BLS QCEW program,
#' assigned to county and NAICS industry, screened for consistency, and
#' aggregated. The source's Month 1, Month 2, and Month 3 employment fields
#' correspond to the first, second, and third calendar month of the quarter.
#' For example, Q2 Month 1 is April, Month 2 is May, and Month 3 is June.
#' These are monthly employment counts from covered establishments, not
#' annual averages, worker-years, or counts of unique people.
#'
#' @source
#' Texas Labor Market Information (Texas LMI) QCEW report:
#' \url{https://texaslmi.com/LMIbyCategory/QCEW}. Downloaded as
#' `data-raw/20261222_texaslmi_qcew.xlsx` on 2026-12-22. The workbook is a
#' Harris County, NAICS 624410, child care services report. Its values are
#' snapshot observations and may be revised by Texas LMI.
#'
#' Variable provenance:
#' \describe{
#'   \item{year, period}{Directly from the QCEW workbook's Year and Period
#'     fields.}
#'   \item{quarter_number}{Derived from Period; 01-04 becomes 1-4.}
#'   \item{month_of_year, calendar_month_name, month_in_quarter}{Derived locally
#'     from Period and the source Month 1, Month 2, and Month 3 columns:
#'     Q1 maps to January-March, Q2 to April-June, Q3 to July-September, and
#'     Q4 to October-December.}
#'   \item{area, area_number}{Directly from the QCEW workbook's Harris County
#'     area fields.}
#'   \item{industry_code, industry, level}{Directly from the QCEW workbook's
#'     NAICS 624410 selection metadata. The NAICS definition is documented at
#'     \url{https://www.census.gov/naics/?input=624410&year=2022&details=624410}.}
#'   \item{month_employment}{Directly reshaped from the QCEW workbook's
#'     Month 1 Employment, Month 2 Employment, and Month 3 Employment fields.
#'     These values are not imported from a separate monthly Texas LMI product.}
#' }
#'
#' @references
#' Texas LMI QCEW: \url{https://texaslmi.com/LMIbyCategory/QCEW}.
#' Texas LMI homepage: \url{https://texaslmi.com/}.
#' U.S. Bureau of Labor Statistics QCEW overview: \url{https://www.bls.gov/cew/overview.htm}.
#' 2022 NAICS 624410: \url{https://www.census.gov/naics/?input=624410&year=2022&details=624410}.
#' 2022 NAICS Manual: \url{https://www.census.gov/naics/reference_files_tools/2022_NAICS_Manual.pdf}.
#'
#' @examples
#' head(texaslmi_qcew_panel_month_employment)
#'
NULL