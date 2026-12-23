# Texas LMI QCEW Data Documentation

## Source and selection

The source is the Texas Labor Market Information (Texas LMI) [Quarterly
Census of Employment and Wages (QCEW) report](https://texaslmi.com/LMIbyCategory/QCEW).
The downloaded workbook is
`data-raw/20261222_texaslmi_qcew.xlsx`, obtained on 2026-12-22 by selecting
Harris County, NAICS `624410` (Child Care Services), the relevant period, and
ownership categories. Texas LMI disseminates QCEW data provided by the Bureau
of Labor Statistics (BLS) and Texas Workforce Commission (TWC); these fields
are not assembled from OEWS occupational wage estimates or another
hours-worked source. QCEW employer reports cover employment subject to
unemployment-insurance reporting.

The workbook's `QCEW Report` worksheet has 292 data rows and 17 columns. It
covers 146 quarters from 1990 Q1 through 2026 Q2 for each of two overlapping
ownership selections: `Private` and `Total All`. The generated package
datasets retain only the 146 `Total All` rows. `Total All` is an all-ownership
aggregate that includes private employers; it is not an additional group to
add to `Private`. The two ownership rows can differ in individual
observations, but are not additive. The cleaned datasets therefore omit the
ownership field. `Hierarchical Ordering` is also omitted because it is a
Texas LMI display/sort field, not a measured employment or wage variable.

NAICS classifies establishments by primary economic activity. The direct
U.S. industry code for child care services is `624410`:

| Digits | Code | NAICS level and title |
| --- | --- | --- |
| 2 | `62` | Sector: Health Care and Social Assistance |
| 3 | `624` | Subsector: Social Assistance |
| 4 | `6244` | Industry group: Child Care Services |
| 5 | `62441` | NAICS industry: Child Care Services |
| 6 | `624410` | U.S. national industry: Child Care Services |

The code is `Child Day Care Services` in the 2017 NAICS title and `Child Care
Services` in the 2022 classification; the six-digit code is unchanged.
NAICS `624410` measures establishments whose primary activity is child care.
It does not measure capacity, slots, enrollment, utilization, prices,
quality, or the number of children served; providers with child care as a
secondary activity may be classified by their primary activity.

Other codes can provide context but are not substitutes for child-care-
specific activity:

| Code | Title | Potential relevance | Limitation |
| --- | --- | --- | --- |
| `611110` | Elementary and Secondary Schools | School-based early education or kindergarten | Includes the broader school workforce, not just child care |
| `624110` | Child and Youth Services | Social assistance for children and youth | Includes services other than routine child care |
| `624190` | Other Individual and Family Services | Other social assistance serving individuals or families | Broad residual category, not specific to children or child care |

Do not describe these alternatives, or totals combining them with `624410`,
as child-care-only activity.

## Texas LMI products relevant to child-care analysis

| Product | Useful measures | Geographic/subject limitation |
| --- | --- | --- |
| [QCEW](https://texaslmi.com/LMIbyCategory/QCEW) | Quarterly establishments, firms, employment, and wages by industry | Direct county-by-industry option; measures covered jobs and employer units, not child-care slots or quality |
| [OEWS](https://texaslmi.com/LMIbyCategory/Wages) | Annual occupational employment and hourly/annual wage estimates | County and industry detail varies; not necessarily published for every occupation/geography |
| [LAUS](https://texaslmi.com/LMIbyCategory/LAUS) | Civilian labor force, employment, unemployment, unemployment rate | County context, not child-care-specific |
| [CES](https://texaslmi.com/LMIbyCategory/CES) | Monthly nonfarm employment by industry | State and metropolitan-area industry data, not a Harris County series |
| [Projections](https://texaslmi.com/LMIbyCategory/Projections) | Ten-year industry and occupation projections | State and workforce development area coverage |
| [Staffing Patterns](https://texaslmi.com/LMIbyCategory/StaffingPatterns) | Occupations associated with an industry | State and workforce development area coverage |

QCEW is the most direct Texas LMI source for Harris County child-care
industry employment and employer counts. It reflects covered employers, not
every informal or self-employed provider or worker.

## Workbook variable dictionary

The first eight workbook fields are stored as text; remaining fields are
numeric. Keep codes and period values as text to preserve leading zeroes.

| Workbook variable | Definition |
| --- | --- |
| `Year` | Calendar year, stored as text. |
| `Period` | Quarter code: `01` = Q1 through `04` = Q4, stored as text. |
| `Area` | Texas LMI area name; `Harris` in all rows. |
| `Area Number` | Texas LMI area identifier; `000201` in all rows. Preserve as text. |
| `Ownership` | `Private` or `Total All`; overlapping coverage, not additive. |
| `Industry Code` | NAICS code; `624410` in all rows. |
| `Industry` | Industry title; `Child Care Services` in all rows. |
| `Level` | NAICS detail level; `6` in all rows. |
| `Establishments` | Number of employer establishments in the industry and area. An establishment is a single physical worksite/economic unit at a location. |
| `Firms` | Number of firms; one firm may own or operate multiple establishments. |
| `Average Employment` | Average employment over the three months of the quarter. |
| `Average Weekly Wage` | Average weekly wage per average covered job in dollars per week: `Total Wages / Average Employment / 13`. Displayed in whole dollars; not an hourly wage. |
| `Total Wages` | Aggregate employer-reported wages paid to covered workers during the quarter, in dollars. |
| `Month 1 Employment` | Employment for the first month of the quarter. |
| `Month 2 Employment` | Employment for the second month of the quarter. |
| `Month 3 Employment` | Employment for the third month of the quarter. |
| `Hierarchical Ordering` | Texas LMI picker ordering value; display/sort metadata, not an employment or wage measure. |

## Collection and interpretation

QCEW is built from employer unemployment-insurance (UI) records compiled by
state agencies and BLS. Covered employers report monthly employment and
quarterly wages. Monthly employment is the number of covered workers on
payroll for the pay period that includes the 12th of each month. State UI
records are assigned to county and industry and aggregated for QCEW reports.
This is a point-in-time job count, not a count of unique people over the
quarter or year. Establishments are worksites; firms are business entities
that may operate multiple worksites.

**Average Weekly Wage** is a derived average per average covered job for the
quarter:

```text
Average Weekly Wage = Total Wages / Average Employment / 13
```

The 13 is QCEW's standard weeks-per-quarter divisor. It is not 12 weeks and
does not use each quarter's exact calendar days. This weekly average is not a
typical worker's paycheck: people may hold multiple jobs, and the data do not
distinguish full-time from part-time jobs.

The workbook does **not** report average weekly hours, hours worked, or
hourly wages. Dividing average weekly wages by 40 imposes an unsupported
40-hour-week assumption and does not create an observed hourly wage. An
hourly rate requires earnings and hours measured for the same workers or
jobs, industry, geography, and period.

**Total Wages** is the employer-reported aggregate wages paid to covered
workers during the quarter. Multiplying the displayed weekly wage by average
employment and 13 may not exactly reproduce total wages because weekly wage
is rounded to whole dollars in the workbook. For 1990 Q1 `Total All`,
employment is 7,198, average weekly wages are $153, and total wages are
$14,361,530. The displayed wage implies
`7,198 * $153 * 13 = $14,316,822`; the unrounded implied weekly wage is about
`$153.48`. The difference is rounding, not a reason to multiply by 12 or by
hours worked.

The latest observation in the downloaded snapshot, 2026 Q2, reports 926
establishments, 798 firms, average employment of 13,616, average weekly wages
of $605, and total wages of $107,170,950 for both ownership selections.
Monthly employment is 13,488, 13,667, and 13,692. These are values in the
downloaded snapshot and may be revised.

## Import and generation notes

The worksheet XML declares an incomplete used range of `A1` although the
data occupy `A1:Q293`. Import the explicit range `A1:Q293` and verify 293
rows including the header and 17 columns. The workbook is left unchanged.

`data-raw/20261222_texaslmi_qcew.r` generates:

- `data/texaslmi_qcew_quarter_establishmentswages.rda`: 146 quarterly rows
  containing establishment, firm, employment, and wage variables.
- `data/texaslmi_qcew_month_employment.rda`: 438 monthly rows, reshaped from
  the three monthly employment fields in each retained quarter.

The monthly script maps Q1 to January-March, Q2 to April-June, Q3 to
July-September, and Q4 to October-December. The `month_of_year` and
`calendar_month_name` fields are derived from quarter and month position.

## References

- Texas LMI [QCEW report](https://texaslmi.com/LMIbyCategory/QCEW)
- Texas LMI [FAQs](https://texaslmi.com/Help/Faqs) and [homepage](https://texaslmi.com/)
- BLS [QCEW overview](https://www.bls.gov/cew/overview.htm)
- BLS [QCEW Handbook of Methods](https://www.bls.gov/opub/hom/cew/)
- U.S. Census Bureau [2022 NAICS 624410](https://www.census.gov/naics/?input=624410&year=2022&details=624410),
  [2017 NAICS 624410](https://www.census.gov/naics/?input=624410&year=2017&details=624410),
  [NAICS reference materials](https://www.census.gov/naics/), and
  [2022 NAICS Manual](https://www.census.gov/naics/reference_files_tools/2022_NAICS_Manual.pdf)
