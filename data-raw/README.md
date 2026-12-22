# Data-raw

The data raw folder contains raw data downloaded.

## data-raw/20261222_texaslmi_qcew.xlsx

### Child care services: NAICS codes

NAICS classifies establishments by their primary economic activity. The direct U.S. industry code for child care services is **624410**. The NAICS hierarchy is:

| Digits | Code | NAICS level and title |
| --- | --- | --- |
| 2 | `62` | Sector: Health Care and Social Assistance |
| 3 | `624` | Subsector: Social Assistance |
| 4 | `6244` | Industry group: Child Care Services |
| 5 | `62441` | NAICS industry: Child Care Services |
| 6 | `624410` | U.S. national industry: Child Care Services |

The first two digits identify the sector; each additional digit narrows the classification. A four-digit code is an industry group, a five-digit code is the NAICS industry, and the six-digit code is the most detailed U.S. national industry. For the 2022 NAICS classification, 624410 is the direct code to use when measuring establishments whose primary activity is providing child care. The 2017 NAICS title was *Child Day Care Services*; the six-digit code is unchanged in the 2022 classification, where the title is *Child Care Services*. Use the six-digit code when it is available; shorter codes are broader aggregation levels, not separate child care activities.

624410 is the best NAICS measure for the child care provider industry because it identifies that activity directly rather than including all schools or all social-assistance providers. It supports establishment, employment, and wage comparisons, but it does **not** measure child-care capacity, slots, enrollment, utilization, prices, quality, or the number of children served. Establishments that provide child care only as a secondary activity may be classified under their primary activity instead.

Other codes may be useful as contextual alternatives when the research question includes school-based early education or other services for children and families. They are not substitutes for a child-care-specific count:

| Code | Title | Why it may be relevant | Limitation as a child-care measure |
| --- | --- | --- | --- |
| `611110` | Elementary and Secondary Schools | May include school-based early education or kindergarten activity. | Covers schools and their broader education workforce, not just child care. |
| `624110` | Child and Youth Services | Covers social-assistance services for children and youth. | Not the general code for routine child day care; includes other child/youth services. |
| `624190` | Other Individual and Family Services | Can include other social-assistance activities serving individuals or families. | Broad residual category, not specific to children or child care. |

Do not describe these alternatives, or totals that combine them with 624410, as child-care-only activity. Their inclusion changes the measured concept and can substantially broaden the count.

For definitions and classification details, see the U.S. Census Bureau's [2022 NAICS lookup for 624410](https://www.census.gov/naics/?input=624410&year=2022&details=624410), [2017 NAICS lookup for 624410](https://www.census.gov/naics/?input=624410&year=2017&details=624410), [NAICS reference materials](https://www.census.gov/naics/), and [2022 NAICS Manual](https://www.census.gov/naics/reference_files_tools/2022_NAICS_Manual.pdf).

### Texas LMI data for Harris County child care analysis

[Texas Labor Market Information (Texas LMI)](https://texaslmi.com/) provides interactive reports with an Excel export. For county-industry data, use the [Quarterly Census of Employment and Wages (QCEW)](https://texaslmi.com/LMIbyCategory/QCEW): select the county area type, Harris County, the time period, ownership, and industry `624410` (*Child Care Services*), then export the report. The workbook documented below is a QCEW export for this selection.

| Texas LMI product | Data useful to child-care analysis | Harris County availability and limits |
| --- | --- | --- |
| [QCEW](https://texaslmi.com/LMIbyCategory/QCEW) | Quarterly industry data, including establishments, firms, employment, and wages. Select NAICS 624410 and an ownership category. | Direct county-by-industry option; best fit for the size and employment of the county's child care industry. It measures covered jobs and employer units, not slots, enrollment, prices, or quality. |
| [Occupational Employment and Wage Statistics (OEWS)](https://texaslmi.com/LMIbyCategory/Wages) | Annual occupational employment and hourly or annual wage estimates; the report allows industry and occupation selections. | Texas LMI describes county coverage. Availability of a particular Harris County by-industry estimate can vary, and estimates may not be published at every detail level. |
| [Local Area Unemployment Statistics (LAUS)](https://texaslmi.com/LMIbyCategory/LAUS) | Civilian labor force, employment, unemployment, and unemployment-rate estimates. | County-level labor-market context, but not childcare-industry-specific. |
| [Current Employment Statistics (CES)](https://texaslmi.com/LMIbyCategory/CES) | Monthly nonfarm employment by industry. | Texas LMI describes state and metropolitan-area industry data, not a Harris County series; the Houston metropolitan area is a broader geographic proxy. |
| [Projections](https://texaslmi.com/LMIbyCategory/Projections) | Ten-year employment projections by industry and occupation. | State and workforce development area coverage, not Harris County-specific. |
| [Staffing Patterns](https://texaslmi.com/LMIbyCategory/StaffingPatterns) | Occupations and employment associated with an industry. | State and workforce development area coverage, not Harris County-specific. |

QCEW is the most direct Texas LMI source for Harris County childcare-industry employment and employer counts; OEWS is a possible source for occupation-specific wages when the county/industry estimate is available. QCEW reflects employment and wages reported by covered employers, not every informal or self-employed provider or worker. None of these products measures child-care slots or the number of children needing care.

### `20261222_texaslmi_qcew.xlsx` data dictionary

**Source:** Texas LMI [QCEW report](https://texaslmi.com/LMIbyCategory/QCEW). The workbook has one worksheet, `QCEW Report`, with **292 data rows and 17 columns**. Each row is one quarter and ownership category for Harris County, NAICS `624410` (*Child Care Services*). It has 146 quarters for each of two ownership selections, `Private` and `Total All`, covering **1990 Q1 through 2026 Q2**. There are no blank cells among the exported data. `Total All` is an all-ownership aggregate and includes private employers; it is not a separate group to add to `Private`.

The first eight fields below are stored as text in the workbook (including year, period, codes, and level); the remaining fields are numeric. Keep period and code fields as text to preserve leading zeroes.

| Variable | Meaning |
| --- | --- |
| `Year` | Calendar year of the QCEW observation, stored as text. |
| `Period` | Quarter code: `01` = Q1, `02` = Q2, `03` = Q3, `04` = Q4; stored as text. |
| `Area` | Texas LMI area name; `Harris` in every row. |
| `Area Number` | Texas LMI area identifier; `000201` in every row. Preserve it as text, including leading zeroes. |
| `Ownership` | Employer ownership selection: `Private` or `Total All`. These rows overlap; do not sum them. |
| `Industry Code` | NAICS code, `624410` in every row. |
| `Industry` | Industry title, `Child Care Services` in every row. |
| `Level` | NAICS detail level, `6` (six-digit industry) in every row. |
| `Establishments` | Number of employer establishments in the industry and area. |
| `Firms` | Number of firms; a firm may operate more than one establishment. |
| `Average Employment` | Average employment across the three months in the quarter. |
| `Average Weekly Wage` | Average weekly wage for the quarter, in dollars. |
| `Total Wages` | Total wages for the quarter, in dollars. |
| `Month 1 Employment` | Employment for the first month of the quarter. |
| `Month 2 Employment` | Employment for the second month of the quarter. |
| `Month 3 Employment` | Employment for the third month of the quarter. |
| `Hierarchical Ordering` | Texas LMI industry-picker ordering value; a display/sort field, not an employment or wage measure. |

**Latest observation in this file (2026 Q2):** both ownership rows report 926 establishments, 798 firms, average employment of 13,616, average weekly wages of $605, and total wages of $107,170,950. Monthly employment is 13,488, 13,667, and 13,692. These are values in this downloaded snapshot, not current estimates guaranteed to remain unchanged after revisions.

**Import note:** the worksheet XML declares the used range as `A1`, although the actual table spans `A1:Q293`. Importers that rely on that declared range may read only the first cell. After importing, check that the result contains 293 rows including the header and all 17 columns. The downloaded workbook is left unchanged.

