# texaslmi_qcew_quarter_establishmentswages
#' Quarterly Texas LMI QCEW Data for Harris County Child Care
#'
#' @description
#' Quarterly Harris County QCEW observations for NAICS 624410,
#' "Child Care Services," from the Texas Labor Market Information (Texas LMI)
#' QCEW report. Each row is one quarter. The source workbook contains 292 rows
#' covering 1990 Q1 through 2026 Q2 across two overlapping ownership selections;
#' this cleaned dataset retains only the 146 "Total All" rows.
#'
#' Establishments and firms are employer counts; average employment and monthly
#' employment measures describe covered jobs, average weekly wage is a wage
#' measure, and total wages is the quarterly wage total. These measures do not
#' measure child-care capacity, enrollment, utilization, prices, quality, or
#' the number of children served. QCEW does not capture every informal or
#' self-employed provider or worker.
#'
#' @name texaslmi_qcew_quarter_establishmentswages
#' @aliases texaslmi_qcew_quarter_establishmentswages
#'
#' @format A data frame with 146 rows and 14 variables:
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
#'   \item{workers_per_establishment}{Derived average covered jobs per employer
#'     establishment, calculated as
#'     \code{average_employment / establishments}. This is a ratio of quarterly
#'     administrative averages, not a count of unique workers at a specific
#'     worksite, a child-to-worker ratio, or a measure of direct-care staffing.}
#'   \item{average_weekly_wage}{Average weekly wage per average covered job,
#'     in dollars per week. QCEW computes this as quarterly total wages divided
#'     by average employment and 13 weeks. This is not an hourly wage; QCEW
#'     does not provide hours worked for this series. The workbook reports
#'     this measure in whole dollars.}
#'   \item{total_wages}{Employer-reported wages paid to covered workers during
#'     the quarter, aggregated across the selected area and industry, in
#'     dollars.}
#' }
#'
#' @details
#' The source workbook also reports a "Private" series. "Private" and
#' "Total All" overlap in coverage because "Total All" is an all-ownership
#' aggregate that includes private employers. The cleaned dataset keeps only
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
#'   \item{average_weekly_wage}{The QCEW weekly wage measure is calculated as
#'     \code{total_wages / average_employment / 13}. It describes weekly wages
#'     per average covered job, not hourly pay or a worker's exact weekly
#'     earnings. The 13-week divisor is the QCEW quarterly convention. No
#'     average weekly hours variable is present, so an hourly wage cannot be
#'     calculated from this dataset alone. The Texas LMI workbook displays the
#'     weekly wage in whole dollars; recomputing total wages from that rounded
#'     value will not necessarily reproduce the reported total.}
#'   \item{total_wages}{Employer-reported wages paid to covered workers during
#'     the quarter, summed for the area and industry from unemployment-
#'     insurance records. This is a quarterly aggregate, not an average
#'     employee's wage or a payroll-cost measure.}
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
#'     staffing patterns, or any other Texas LMI product. QCEW does not report
#'     hours worked in this table; hourly wages cannot be inferred without an
#'     hours measure for the same covered jobs.}
#'   \item{workers_per_establishment}{Derived locally from
#'     \code{average_employment / establishments}. It is calculated only for
#'     positive establishment counts; no separate source measure is used.}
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
#' head(texaslmi_qcew_quarter_establishmentswages)
#'
NULL

# bls_oews_texas_childcare_wages
#' Texas OEWS Childcare Worker Wage Estimates
#'
#' @description
#' Annual Texas statewide Occupational Employment and Wage Statistics (OEWS)
#' cross-industry estimates for Childcare Workers. The series contains one
#' observation for each year from 1998 through 2025. It retains BLS nominal
#' wage estimates and adds separately named values converted to May 2026
#' dollars using the BLS CPI-U.
#'
#' @name bls_oews_texas_childcare_wages
#' @aliases bls_oews_texas_childcare_wages
#'
#' @format A data frame with 28 rows and 43 variables:
#' \describe{
#'   \item{year}{OEWS estimate year, integer, 1998-2025.}
#'   \item{release_month}{Release month: 5 for May or 11 for November. The
#'     1998-2002 source archives do not identify a month, so these values are
#'     missing.}
#'   \item{area_code, area_title}{BLS area code and published title; Texas
#'     statewide area code is 48.}
#'   \item{area_type}{BLS area type code; 2 denotes a state.}
#'   \item{prim_state, state}{Primary state code and name as supplied by BLS.}
#'   \item{occupation_code, occupation_title}{Original BLS occupation code
#'     and title. Code 68038 is the legacy 1998 classification; later records
#'     use SOC 39-9011.}
#'   \item{total_employment}{Estimated wage-and-salary employment in this
#'     occupation and geography, across industries.}
#'   \item{employment_prse_pct}{Relative standard error of estimated
#'     employment, in percent.}
#'   \item{mean_wage_prse_pct}{Relative standard error of the mean wage
#'     estimate, in percent.}
#'   \item{cpi_u_index_may}{Estimate-year May CPI-U index, BLS series
#'     CUUR0000SA0.}
#'   \item{cpi_u_index_may_2026}{May 2026 CPI-U index, 335.123.}
#'   \item{cpi_adjustment_factor}{May 2026 CPI-U divided by estimate-year
#'     May CPI-U. Multiply nominal wage estimates by this factor for May 2026
#'     dollars.}
#'   \item{hourly_mean_nominal, hourly_median_nominal}{Published mean and
#'     median hourly wages, dollars per hour in the estimate year's dollars.}
#'   \item{hourly_pct10_nominal, hourly_pct25_nominal, hourly_pct75_nominal,
#'     hourly_pct90_nominal}{Published hourly wage percentiles, dollars per
#'     hour in the estimate year's dollars.}
#'   \item{hourly_mean_2026_dollars, hourly_median_2026_dollars}{Mean and
#'     median hourly wages converted to May 2026 dollars.}
#'   \item{hourly_pct10_2026_dollars, hourly_pct25_2026_dollars,
#'     hourly_pct75_2026_dollars, hourly_pct90_2026_dollars}{Hourly wage
#'     percentiles converted to May 2026 dollars.}
#'   \item{annual_mean_nominal, annual_median_nominal}{Published mean and
#'     median annual wages, dollars per year in the estimate year's dollars.}
#'   \item{annual_pct10_nominal, annual_pct25_nominal, annual_pct75_nominal,
#'     annual_pct90_nominal}{Published annual wage percentiles, dollars per
#'     year in the estimate year's dollars.}
#'   \item{annual_mean_2026_dollars, annual_median_2026_dollars}{Mean and
#'     median annual wages converted to May 2026 dollars.}
#'   \item{annual_pct10_2026_dollars, annual_pct25_2026_dollars,
#'     annual_pct75_2026_dollars, annual_pct90_2026_dollars}{Annual wage
#'     percentiles converted to May 2026 dollars.}
#'   \item{source_release_year}{Release year recorded in the source workbook.}
#'   \item{source_workbook}{Name of the workbook extracted from the archive.}
#'   \item{source_archive}{Name of the original BLS archive ZIP.}
#'   \item{source_url}{BLS archive URL recorded by the extractor.}
#' }
#'
#' @details
#' These are all-industry occupational estimates, not industry-specific
#' childcare jobs, and are not a county-level series. The 2003 and 2004
#' extracts contain both May and November estimates; this dataset selects the
#' May record to maintain one observation per year. The 1998 source uses
#' legacy code 68038 and is not assumed to be directly comparable with the
#' SOC 39-9011 series beginning in 1999.
#'
#' BLS wages are not rebased to a common 2026 price level in the original
#' releases. The `_nominal` variables preserve the published dollar values.
#' The `_2026_dollars` variables use
#' `nominal wage * (May 2026 CPI-U / May estimate-year CPI-U)`, where the
#' national, all-items CPI-U is BLS series CUUR0000SA0. The base is the May
#' 2026 index (335.123), so adjusted amounts are in May 2026 purchasing power.
#' The source archives do not identify a month for 1998-2002; May CPI is used
#' for consistency and is an approximation for those records. CPI adjustment
#' does not fix OEWS classification, survey-method, or estimation changes.
#' BLS advises that OEWS is designed for cross-sectional estimates and
#' discourages time-series analysis.
#'
#' Annual and hourly wage percentiles are reported by BLS. Missing or
#' suppressed values remain missing. OEWS estimates cover wage-and-salary
#' workers and exclude self-employed workers, owners and partners in
#' unincorporated firms, household workers, and unpaid family workers. Wages
#' are straight-time gross pay and exclude overtime and employer benefits.
#'
#' @source
#' BLS [OEWS downloadable tables](https://www.bls.gov/oes/tables.htm), extracted
#' to `data-raw/20261222_bls_oews.csv` from the state archives listed there.
#' The source-processing script is
#' `data-raw/20261222_bls_oews_download.r`. CPI-U values are from BLS series
#' CUUR0000SA0, stored in `data-raw/20261222_bls_cpi_may.csv`; full details and
#' variable provenance are in `data-raw/20261222_bls_oews.md`.
#'
#' @references
#' BLS [OEWS technical notes](https://www.bls.gov/oes/current/oes_tec.htm);
#' BLS [OEWS frequently asked questions](https://www.bls.gov/oes/oes_ques.htm);
#' BLS [CPI data](https://www.bls.gov/cpi/data.htm);
#' BLS [Public Data API](https://www.bls.gov/developers/).
#'
#' @examples
#' head(bls_oews_texas_childcare_wages)
#' bls_oews_texas_childcare_wages[
#'   , c("year", "hourly_mean_nominal", "hourly_mean_2026_dollars")
#' ]
#'
NULL

# bls_oews_houston_msa_childcare_wages
#' Houston MSA OEWS Childcare Worker Wage Estimates
#'
#' @description
#' May cross-industry OEWS wage estimates for Childcare Workers in the
#' metropolitan area that includes Harris County, Texas. The dataset has four
#' annual observations for 2022-2025 and preserves both the published nominal
#' estimates and their May 2026 CPI-adjusted equivalents.
#'
#' This is **not a Harris County-only wage series**. The estimates cover the
#' full Houston metropolitan area, including Harris County and other counties.
#'
#' @name bls_oews_houston_msa_childcare_wages
#' @aliases bls_oews_houston_msa_childcare_wages
#'
#' @format A data frame with 4 rows and 43 variables. The same variables and
#'   definitions as `bls_oews_texas_childcare_wages` apply here.
#'
#' @details
#' BLS area code 26420 is selected for each year. Its published title is
#' “Houston-The Woodlands-Sugar Land, TX” in 2022 and 2023, then
#' “Houston-Pasadena-The Woodlands, TX” in 2024 and 2025. The 2024 estimate
#' adopts metropolitan delineations based on the 2020 Census and OMB Bulletin
#' 23-01; the area title and geographic definition therefore change within the
#' series. The area contains Harris County, but also contains other counties,
#' so do not interpret this as Harris County's wage estimate. Earlier annual
#' OEWS metropolitan estimates are not present in the input CSV.
#'
#' The `_nominal` fields retain BLS-published wages. The `_2026_dollars`
#' fields use the ratio of May 2026 CPI-U (335.123) to the estimate-year May
#' CPI-U, BLS series CUUR0000SA0. These CPI-adjusted values account only for
#' general consumer price inflation; they do not address changes in OEWS
#' methods, occupation classification, or metro boundaries. BLS discourages
#' time-series analysis of OEWS data.
#'
#' @source
#' BLS [OEWS metropolitan and nonmetropolitan area estimates](https://www.bls.gov/oes/tables.htm),
#' extracted to `data-raw/20261222_bls_oews.csv`; data processing is in
#' `data-raw/20261222_bls_oews.r`. CPI values are stored in
#' `data-raw/20261222_bls_cpi_may.csv`. See
#' `data-raw/20261222_bls_oews.md` for source and variable details.
#'
#' @references
#' BLS [OEWS technical notes](https://www.bls.gov/oes/current/oes_tec.htm);
#' BLS [OEWS frequently asked questions](https://www.bls.gov/oes/oes_ques.htm);
#' [OMB Bulletin 23-01](https://www.bls.gov/bls/omb-bulletin-23-01-revised-delineations-of-metropolitan-statistical-areas.pdf);
#' BLS [CPI data](https://www.bls.gov/cpi/data.htm).
#'
#' @examples
#' bls_oews_houston_msa_childcare_wages[
#'   , c("year", "area_title", "hourly_mean_2026_dollars")
#' ]
#'
NULL

# texaslmi_qcew_month_employment
#' Monthly Texas LMI QCEW Employment Data for Harris County Child Care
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
#' @name texaslmi_qcew_month_employment
#' @aliases texaslmi_qcew_month_employment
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
#' within each retained source quarter. The cleaned dataset contains 438 monthly
#' observations for "Total All" only. The source's overlapping "Private" series
#' is omitted rather than duplicated or summed. The final monthly dataset has no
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
#' head(texaslmi_qcew_month_employment)
#'
NULL