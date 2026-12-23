# Texas Child-Care Center Capacity and Children Served

Research memorandum prepared 2026-12-23

## Bottom line

There is no single public source located that provides a historical,
center-level panel of all Texas or Harris County child-care establishments
with both licensed slots and children actually enrolled or attending, on a
definition that matches QCEW NAICS 624410 and OEWS SOC 39-9011.

The best available sources answer different parts of the question:

1. **Licensed maximum capacity, current snapshot, broad regulated universe:
   HHSC.** HHSC's operation-level public data include `TOTAL_CAPACITY`,
   location, operating status, operation type, and care type. On the
   2026-12-23 snapshot, Harris County had 1,243 active, not-temporarily-closed
   `Licensed Center` / `Child Care Program` operations with 169,055 licensed
   places. These are permitted places, not enrolled or attending children.
2. **Site-level enrollment and licensed capacity, recent partial universe:
   TDA CACFP.** Texas Department of Agriculture (TDA) program-year site files
   include a child-care flag, site license number, licensed capacity, and
   participants enrolled. Filtering to active Harris County child-care sites
   with a license number produces roughly 52,000-57,000 reported participants
   across 627-692 site records in program years 2023-24 through 2025-26.
   This covers participating CACFP sites, not all licensed centers, and the
   enrollment field is not a daily attendance or unique-child count.
3. **Children receiving subsidized care, historic and center-type-specific
   at a broader geography: TWC Child Care by the Numbers (CCBN).** TWC reports
   average children served per day and annual unduplicated children, with a
   licensed-center breakout for the Gulf Coast workforce area. Its history
   begins in Board Contract Year (BCY) 2015, starting October 2014. It is a
   subsidy-program count for a multi-county workforce area, not all children
   in Harris County centers.
4. **County/ZIP CCDF counts: TWC ACF-801 datasets.** These provide monthly
   counts of subsidized children by county or ZIP, but county is the child's
   family/residence geography, not the location of the center; a companion
   facility list does not assign a child count to each provider.
5. **Historical legal ratios do not convert the QCEW/OEWS worker series into
   children served.** The Texas rules are age-, group-, and facility-specific.
   QCEW employment is not a count of simultaneous direct-care caregivers, and
   OEWS childcare-worker estimates are cross-industry. For a current legal
   maximum, the HHSC license capacity is a better measure than multiplying
   employment by a statutory ratio.

The most defensible output for a current cross-section is therefore to report
HHSC licensed capacity as capacity, TDA site-reported enrollment as a
CACFP-only enrollment measure, and TWC's child counts as subsidized care.
They should not be combined into one "children served" total.

## Scope and unit alignment

The project's QCEW data cover employer establishments in NAICS 624410,
`Child Care Services`, quarterly from 1990 Q1 through the available 2026
quarters. QCEW counts employer worksites and covered jobs; it does not count
licensed facilities, places, child enrollment, or attendance. The downloaded
Harris County QCEW snapshot reports 926 establishments and average employment
of 13,616 in 2026 Q2. See the project's [QCEW definitions and coverage](./20261222_texaslmi_qcew.md).

The project's OEWS data cover SOC 39-9011, `Childcare Workers`, across
industries, not just employees of NAICS 624410 centers. The county-level
Harris series is not available in the project extract; the Houston
metropolitan estimate includes counties beyond Harris. OEWS and QCEW also
differ in survey/administrative coverage and geography. See
[OEWS definitions and comparability notes](./20261222_bls_oews.md).

HHSC defines a child-care center as a licensed facility caring for seven or
more children for less than 24 hours a day, ordinarily at a location other
than the permit holder's home. The current rule preserves a pre-September
2003 exception for a center located in the permit holder's home. HHSC also
classifies before/after-school and school-age-only programs separately from
the general `Child Care Program` category. A reasonable center-based analysis
should keep those HHSC categories separate unless the intended QCEW scope
explicitly includes them.

The units are not one-to-one:

- A QCEW establishment is an employer worksite classified by its primary
  economic activity. It is not necessarily one HHSC operation or one TDA
  site.
- An HHSC operation is a regulated permit record. The permit's `TOTAL_CAPACITY`
  is the maximum number of children that operation may serve under its
  license, not a census of children present.
- A TDA CACFP site is a meal-program site identified by a sponsor/site
  identifier. A site license number can support a crosswalk to HHSC, but the
  TDA site record should not automatically be treated as one distinct QCEW
  establishment or one unique HHSC operation.
- A TWC CCS/CCDF child is a child receiving public subsidy assistance, not
  every child in a provider's enrollment.
- An OEWS worker is an occupational estimate across industries, not an
  HHSC-licensed center caregiver.

These differences explain why counts of HHSC operations, QCEW establishments,
TDA program sites, and TWC subsidy providers will not match.

## Public and administrative source inventory

### 1. HHSC Child Care Licensing operations: best current licensed-capacity source

**Source:** HHSC's [Child Care Licensing operations dataset](https://data.texas.gov/d/bc5r-88dy)
on the Texas Open Data Portal. The dataset has operation identifiers and
numbers, county, operation and care types, operating and temporary-closure
status, issuance date, licensed age groups, and `TOTAL_CAPACITY`. The
operation ID is the key HHSC uses to connect its licensing datasets.

The portal record was created in 2015 and updated on 2026-12-23. That
creation date does **not** make the current downloaded view a historical
capacity panel: the observations are a current snapshot, not archived
capacity for each year since 2015.

#### Snapshot counts

Filters used for the following counts:

- `OPERATION_TYPE = 'Licensed Center'`
- `OPERATION_STATUS = 'Y'` (operating)
- `TEMPORARILY_CLOSED = 'NO'`
- Report county and `CARE_TYPE` separately

| County | HHSC care type | Active operations | Sum of `TOTAL_CAPACITY` |
|---|---|---:|---:|
| Texas | Child Care Program | 7,996 | 975,808 |
| Texas | Before/After School Program | 963 | 82,094 |
| Texas | School Age Program | 631 | 69,568 |
| Harris | Child Care Program | 1,243 | 169,055 |
| Harris | Before/After School Program | 135 | 14,443 |
| Harris | School Age Program | 101 | 10,281 |

The first and fourth rows are the most direct match to ordinary licensed
center-based child care. The other two program types are also licensed
centers, but should remain distinct in a main analysis: they have different
program definitions and may be subject to different standards. The numbers
are snapshot totals as retrieved 2026-12-23 and may change as operations
open, close, or change capacity.

For reproducibility, the core Socrata query is:

```text
https://data.texas.gov/resource/bc5r-88dy.json
  ?$select=county,care_type,count(*) as operations,
           sum(total_capacity) as licensed_capacity
  &$where=operation_type='Licensed Center'
          AND operation_status='Y'
          AND temporarily_closed='NO'
  &$group=county,care_type
```

To keep only the usual center program, add
`AND care_type='Child Care Program'`. In a script or browser, URL-encode the
spaces and line breaks.

**Interpretation:** `TOTAL_CAPACITY` is the operation's licensed capacity,
which is the strongest public measure located for current legal slots across
the regulated center universe. It is not actual enrollment, occupancy, daily
attendance, or the number of children served during a year. The data contain
license/operation identifiers, so point-in-time matching to employer data
could be investigated, but a public QCEW employer-to-license crosswalk was
not identified.

### 2. HHSC Child Care Regulation Data Book: historical regulation context,
not a historical slot panel

HHSC's [Child Care Regulation Statistics](https://www.hhs.texas.gov/about/records-statistics/data-statistics/child-care-regulation-statistics)
page links to an interactive Tableau data book and an Excel version of the
Child Day Care Regulation Data Book. HHSC describes the book as covering the
past 10 fiscal years "when available," with county, regional, and statewide
totals for such items as child population, applications accepted, permits
issued, regulatory activity, and employee statistics.

This is useful for describing the number and activity of regulated operations
over recent years, but it is not a public permit-by-permit annual history of
licensed child places or actual enrollment. HHSC cautions that year-to-year
comparisons can be affected by agency realignments, policy changes, and
automation in case management and reporting. HHSC's page also provides an
Open Records contact for requests for additional data.

### 3. TDA CACFP center site files: recent site-level enrollment and capacity
for a participating subset

TDA publishes annual [CACFP center site-level contact and program
participation files](https://data.texas.gov/browse?Dataset-Category_Agency=Texas%20Department%20of%20Agriculture).
The verified site-level resources are:

- [Program Year 2023-2024](https://data.texas.gov/d/kpi2-kf42)
- [Program Year 2024-2025](https://data.texas.gov/d/mjnz-xwcy)
- [Program Year 2025-2026](https://data.texas.gov/d/py3b-tqc9)

A CACFP program year runs October 1 through September 30. The files contain
site-level fields such as `CESiteID`, `SiteCounty`, `SiteLicenseNumber`,
`SiteLicenseCapacity`, `TotalParticipantsEnrolled`, site status, age range,
and flags for child care, Head Start, At-Risk, adult day care, and outside
school hours. They are useful both as a limited enrollment source and as a
way to identify CACFP sites that may be crosswalked to HHSC by site license
number.

Use `SiteCounty` for the physical location of the site; `CECounty` refers to
the county of the contracting entity/sponsor. TDA's dataset metadata says
the site files update daily until 90 days after the program year closes, then
remain published without further updates.

CACFP centers are broader than ordinary licensed child-care centers: the
program includes adult day care, child-care centers, At-Risk sites, Head
Start, emergency shelters, and sites serving children outside school hours.
For a center-oriented query, use `SiteCounty` (site location, not sponsor
county), `ChildCare='Y'`, active site status, and a non-terminated site.
Retain the program-type flags to decide whether to keep mixed Head Start or
out-of-school-hours sites. The site-level files may include records that
cancelled after initial approval, so filter to active/non-terminated records
for a current participation measure.

#### Harris County example

The following program-year summaries use
`SiteCounty='HARRIS'`,
`ChildCare='Y'`,
`SiteStatus='ACTIVE'`,
`SiteTerminationStatus IS NULL`, and a non-null `SiteLicenseNumber`.
Every row remaining under these filters had a non-null licensed capacity in
the queries below.

| Program year | CACFP child-care site records | Sum of licensed site capacity | Sum of `TotalParticipantsEnrolled` |
|---|---:|---:|---:|
| 2023-2024 | 692 | 83,138 | 57,470 |
| 2024-2025 | 627 | 78,766 | 52,685 |
| 2025-2026 | 674 | 85,075 | 55,725 |

Example query for 2025-2026:

```text
https://data.texas.gov/resource/py3b-tqc9.json
  ?$select=count(*) as sites,
           count(sitelicensecapacity) as sites_with_capacity,
           sum(sitelicensecapacity) as licensed_capacity,
           sum(totalparticipantsenrolled) as participants_enrolled
  &$where=sitecounty='HARRIS'
          AND childcare='Y'
          AND sitestatus='ACTIVE'
          AND siteterminationstatus IS NULL
          AND sitelicensenumber IS NOT NULL
```

Substitute `kpi2-kf42` or `mjnz-xwcy` for the resource ID to query the earlier
years. These are totals across TDA site records, not a de-duplicated count of
unique children in Harris County. The participant measure is a site-reported
enrollment measure in CACFP program reporting, not daily attendance; the
files describe enrollment for the month preceding the program application.
Do not assume it covers every enrolled child at every participating center
or that all children are unique across sites. Do not label the ratio of
participants to licensed capacity an occupancy rate without validating those
definitions and crosswalks.

These annual numbers are useful as a recent partial panel, but changes in
CACFP participation, site reporting, and program flags can change coverage.
They do not show that total Harris child-care enrollment rose or fell. In the
2025-2026 filtered set, 671 sites were flagged only as child care, two were
also flagged Head Start, and one was also flagged outside-school-hours. For
strict alignment to HHSC's general `Child Care Program` category, crosswalk
the site license numbers to current HHSC records and make the inclusion rule
explicit. Also check for multiple CACFP site rows mapping to one HHSC
operation before comparing establishment totals.

### 4. TWC Child Care by the Numbers: actual subsidized children, with a
center-only breakout at workforce-area geography

TWC's [Child Care by the Numbers](https://www.twc.texas.gov/data-reports/child-care-numbers)
is a particularly useful source for children actually receiving subsidized
care. It provides current and historical statewide and workforce-area
statistics on the number of children served and their provider types. The
page defines two child measures:

- **Average children per day:** the average number receiving care each day.
- **Unduplicated children:** the number of distinct individual children
  served for one or more days in the reporting period.

TWC reports data monthly and annually. Annual years are Board Contract Years
(October 1-September 30); the annual series begins in October 2014 (BCY 2015).
The page offers monthly and annual downloadable workbooks. TWC cautions that
policy changes, collection/reporting-method changes, differences between
urban and rural workforce areas, and seasonal need affect comparisons over
time.

The Gulf Coast Workforce Development Board is the relevant Houston-area
report, but it is a multi-county workforce area, not Harris County. Its
center-type table is nevertheless a direct measure of subsidized children in
licensed centers:

- In BCY 2026, the annual workbook's `KPD by Provider Type` sheet reports an
  average of **30,420 children per day in licensed centers** in the Gulf
  Coast workforce area.
- The September 2026 monthly workbook reports **32,940 children per day in
  licensed centers** in that area.
- The BCY 2026 `Total Kids` sheet reports **48,296 unduplicated children**
  overall (all provider types) in the same workforce area; this is not a
  center-only or Harris-only number.

The provider-type charts exclude relative and out-of-state providers because
those providers are not in the Texas Rising Star provider series. The broad
overall daily measure includes them. When using a center-only number, use the
licensed-center field in `KPD by Provider Type`, not the overall count or the
unduplicated all-provider count. These are children served through TWC's
Child Care Services (CCS) subsidy program; they are not all children enrolled
in the market.

The Gulf Coast report currently covers July 2025-September 2026 monthly. TWC
also notes that waiting-list numbers from January 2025 forward are not
finalized because of data issues following launch of a new child-care case
management system. Do not use those waitlist figures as a complete trend.

### 5. TWC ACF-801 and related CCDF reports: county counts, but not
provider-location enrollment

TWC's [Child Care Data, Reports and Plans](https://www.twc.texas.gov/programs/child-care/data-reports-plans)
page links to monthly ACF-801 datasets for:

- Children served by county/ZIP code;
- Families served by county/ZIP code; and
- Child-care facilities providing services.

ACF-801 reports CCDF-subsidized families and children. The county/ZIP
children tables group by the family's county/ZIP, not necessarily the
provider's location. For example, Harris County's ACF-801 count should be
described as subsidized children associated with Harris-resident families,
not children attending Harris County centers. TWC's facility files identify
providers and include location ZIP and a center-type indicator (in the 2024
Q2 file, `TypeCC=4` denotes a center), but do not provide a count of
subsidized children for each listed center. Provider lists can identify the
CCS-participating subset; they cannot recover total center enrollment.

Illustrative county table values from the public releases:

- March 2023, Harris: 5,998 infant/toddler + 8,301 pre-K + 8,640 school-age
  children = **22,939**.
- September 2024, Harris: 7,096 + 9,588 + 9,466 = **26,150**.

These are monthly CCDF assistance counts, not total market enrollment,
annual unique children, or site-level center counts. Small cells may be
masked. The county table, center provider list, and CCBN workforce-area
series have different geographies and should not be merged as if they were
one measure.

TWC also documents that its TX3C case-management system includes
KinderConnect attendance tracking, KinderSign check-in/out, KinderTrack
eligibility/enrollment/payment functions, and Provider Central where a
provider can enter available slots. Those are promising administrative leads
for subsidized-child attendance or current vacancies, but they are not
publicly downloadable all-center enrollment/capacity panels. A request to TWC
for aggregate provider-level CCS attendance/enrollment, and the definitions
and historical coverage of those measures, may be worthwhile.

### 6. TWC child-care desert and market-rate products

TWC publishes a [Texas Child Care Deserts by ZIP Code workbook](https://www.twc.texas.gov/sites/default/files/ccel/docs/child-care-desert-by-zip-code.xlsx).
TWC defines a child-care desert as an area where the number of children
younger than six with working parents is at least three times the capacity
of licensed child-care providers in the area. This can provide a geographic
capacity-versus-demand indicator, but it is not actual enrollment and should
not be assumed to isolate centers from licensed homes without checking the
workbook's fields and construction.

The [Texas Child Care Market Rate Survey](https://txicfw.socialwork.utexas.edu/research/project/child-care-market-rate-survey/)
reports prices charged to the public across the 28 workforce areas (2012 to
present). It is relevant for market prices and subsidy reimbursement, but
the published survey description does not make it a census of center slots
or children enrolled.

### 7. Harris County government

The statewide licensing authority is HHSC under Chapter 42 of the Texas
Human Resources Code. I did not identify a Harris County government
center-level public registry with licensed capacity or children enrolled
that supplements the HHSC operation data. Local health, building, and fire
requirements can impose additional conditions or lower the practical
capacity, but those inspections are not a substitute for HHSC's licensed
capacity or a countywide child-enrollment register. HHSC's own Chapter 746
guidance notes that local ordinances or fire marshals may impose additional
limits.

The TWC Gulf Coast workforce area includes more geography than Harris
County. It should not be relabeled as a Harris County estimate.

### 8. Other partial administrative/survey sources

- **Head Start Program Information Report (PIR):** ACF's annual reporting
  for Head Start and Early Head Start includes enrollment and children
  served for the Head Start program population. It is a useful program
  subset, not all Texas centers; the available reporting geography/unit
  should be checked before using it as a facility-level series.
  [PIR information](https://headstart.gov/data/article/program-information-report-pir)
- **National Survey of Early Care and Education (NSECE):** ACF's provider
  surveys are a potential source for provider-reported enrollment and
  capacity and for validating assumptions. They are periodic national
  surveys, not an annual Harris County panel or census of NAICS 624410
  establishments. See the [ACF/OPRE NSECE project](https://acf.gov/opre/project/national-survey-early-care-and-education-nsece)
  and [2019 NSECE public-use data](https://www.icpsr.umich.edu/web/ICPSR/studies/38535).

## Research papers and published methods

1. **Byrd-Williams et al. (2019), "Physical activity, screen time, and
   outdoor learning environment practices and policy implementation: a
   cross sectional study of Texas child care centers."** *BMC Public
   Health* 19, 274. The study invited licensed Texas homes and centers with
   publicly listed email addresses in the then-DFPS directory (6,568
   providers); 827 responded, and exclusions yielded 481 center-only
   respondents. This shows how Texas researchers used the licensing
   directory as a sampling frame. It is a statewide convenience survey, not
   a source of facility enrollment or capacity.
   [Article / abstract](https://pubmed.ncbi.nlm.nih.gov/30845946/)
   | [DOI](https://doi.org/10.1186/s12889-019-6588-5)
2. **Schexnayder et al. (2004), "The Texas Child Care Subsidy Program After
   Devolution to the Local Level: A Product of the Study of Child Care
   Devolution in Texas."** This research report is useful for understanding
   Texas subsidy administration and the role of local workforce boards. It
   concerns the subsidy system, not the full population of children enrolled
   in every licensed center.
   [Texas Digital Library record](https://doi.org/10.26153/tsw/41650)
3. **Center for American Progress (2018), "America's Child Care Deserts in
   2018."** This policy analysis compares licensed capacity/supply with
   demand from children under five. It is a useful precedent for a
   capacity-versus-population measure, not a measure of attendance or
   center-level enrollment and not a peer-reviewed Texas provider census.
   [Report](https://www.americanprogress.org/article/americas-child-care-deserts-2018/)

Among the sources reviewed, no published paper provided a comprehensive
Harris County or Texas center-level enrollment panel that could be directly
matched to the project's QCEW/OEWS time series.

## Texas rules: current requirements and what they can tell us

HHSC's [Minimum Standards page](https://www.hhs.texas.gov/providers/child-care-regulation/minimum-standards)
links to the current [Chapter 746 Minimum Standards for Child-Care
Centers](https://www.hhs.texas.gov/sites/default/files/documents/doing-business-with-hhs/provider-portal/protective-services/ccl/min-standards/chapter-746-centers.pdf)
(revised December 2025) and the separate [Chapter 744 School-Age and Before
or After-School Programs](https://www.hhs.texas.gov/sites/default/files/documents/chapter-744-school-age.pdf).
The Chapter 746 ratios below apply to centers caring for 13 or more children
under its classroom-ratio provisions; they are not a universal rule for
every QCEW 624410 employer or every school-age-only operation.

### Chapter 746 classroom ratios and group sizes for centers with 13 or more
children

| Age of children in group | Maximum children per caregiver (§746.1601) | Maximum group size / children for two or more caregivers (§746.1609) |
|---|---:|---:|
| 0-11 months | 4 | 10 |
| 12-17 months | 5 | 13 |
| 18-23 months | 9 | 18 |
| 2 years | 11 | 22 |
| 3 years | 15 | 30 |
| 4 years | 18 | 35 |
| 5 years | 22 | 35 |
| 6-8 years | 26 | 35 |
| 9-13 years | 26 | 35 |

The ratio is the maximum number of children **one caregiver is responsible
for**, and groups are defined by assigned caregiver(s) and a classroom or
well-defined physical space. The group size is an additional limit: for
example, two caregivers cannot supervise 52 school-age children as one
group, because the maximum group size for ages 6-13 is 35.

Centers with 12 or fewer children use a separate mixed-age ratio table in
§746.1701, not the age-specific table above. The table permits up to 12
children per caregiver in some combinations of children 18 months and older,
but reduces the maximum as infants are added (for example, four children
under 18 months and no older children permits four children per caregiver).
Group-size limits and age-combination rules also apply. A ratio table alone
does not determine a center's license capacity.

### Physical capacity and other constraints

- Section 746.4201 generally requires at least **30 square feet of indoor
  activity space for each licensed child**, subject to specific exceptions.
- Sections 746.4205 and 746.4213 require room-space limits to be applied;
  HHSC excludes non-activity space and uses designated classroom space in
  determining capacity. The standards note that local ordinances or fire
  marshals may impose additional restrictions.
- Section 746.4301 generally requires **80 square feet of outdoor activity
  space per child using the area at one time**, and outdoor space equal to at
  least 25 percent of licensed indoor capacity, with specified exceptions
  and grandfathering.
- The current permit's licensed capacity already reflects HHSC's operation-
  level approval. It is therefore preferable to an analyst independently
  reconstructing a legal maximum from aggregate employment.

### Can worker counts be multiplied by these ratios?

Not as a defensible estimate of children served or as a legal upper bound for
the project's totals. A calculation such as
`OEWS childcare workers x 26` would assume that every reported job is:

1. in an HHSC-licensed Texas child-care center;
2. a qualified caregiver, rather than a director, administrator, cook,
   bus driver, or another childcare worker in a different industry;
3. working at the same instant as the children counted; and
4. supervising only children aged 6-13, for whom the largest Chapter 746
   classroom ratio applies.

Those assumptions are unsupported. QCEW average employment is jobs on
payroll across a quarter, not concurrent classroom caregivers or FTE hours;
the QCEW file has no hours-worked field. OEWS is cross-industry and the
Houston estimate is not Harris County-only. Age mix, multiple groups,
maximum group sizes, room-by-room usable space, staffing schedules, permit
capacity, and separate Chapter 744/747 operation types all matter.

A strictly conditional scenario could take observed direct-care caregivers
present at a particular time, assign ages to groups, apply the age-specific
ratio and group-size rules, and cap the result at each center's licensed
capacity and physical limits. The project does not have those inputs. Using
industry employment times the largest ratio would be a deliberately
unrealistic sensitivity bound, not an estimate of actual care or a
regulatorily valid countywide bound.

## Rule and data changes over time

The project's time span (QCEW from 1990; OEWS from 1998) is longer than any
single located enrollment/capacity source. The rule sources and data systems
also have breaks:

| Period / date | Verified change or limitation | Implication |
|---|---|---|
| Before 1999 | The Texas Secretary of State's current TAC search is the route to rules in effect from 1999 onward. The pre-1999 versions of the former child-care licensing rules were not verified in the materials reviewed. | Do not apply today's ratios to the 1990s QCEW observations without recovering the operative historical rules. |
| September 2003 | The current Chapter 746 standards label the main center ratio and group-size provisions (§§746.1601 and 746.1609) September 2003. The center definition also preserves a pre-September 2003 permit-holder-home exception. Physical-space sections contain transition/grandfather provisions for certain older permits. | The current schedule traces to the 2003 standards, but the section date alone does not prove there were no intervening amendments. Centers and capacity rules around the 2003 transition are not necessarily comparable. |
| April 2017 | Section 746.4207, as printed in the current standards, describes a grandfathered 20-square-foot indoor-space allowance for certain pre-September 2003 kindergarten, nursery-school, or school facilities, lasting only while the old permit remains valid. | Physical capacity depends on permit history, not only the current general 30-square-foot rule. |
| March 2023 | Section 746.1605 is dated March 2023 and limits combining infants with older children at centers with 13 or more children: the oldest child in a mixed group may be no more than 18 months older than the youngest. Centers with 12 or fewer children have a separate rule. | Age mixing can change feasible room/group composition even when the printed age-specific ratio table is unchanged. |
| August/December 2024 | HHSC lists Chapter 746 amendments for pre-employment affidavits, parent rights/director-led training, and interim directors. The current standards also date the field-trip ratio provision to September 2024. | Rule versions and provider obligations changed; these changes should not be treated as evidence of a changed ordinary classroom ratio schedule. |
| 2015-2017 administrative reorganization | HHSC says HHS rules moved across Texas Administrative Code titles following statutory changes to the HHS system; current child-care standards are under Title 26. | Older rule searches may use earlier TAC titles and agency names. |
| Fiscal 2011 classification change (historical HHSC metadata) | Licensed-center operations were categorized into Before/After School, School-Age Program, and Child Care Program. HHSC also warns that policy, agency, and automation changes affect historical data comparisons. | A historical licensed-operation series needs category crosswalks; do not treat current HHSC care-type labels as invariant back to 1990. |

HHSC's minimum-standards page links adopted-change memos and displays for
recent versions. HHS explains that rules are published in the Texas Register
and then codified in the TAC; the current [Texas SOS rules portal](https://texas-sos.appianportalsgov.com/rules-and-meetings?chapter=746&interface=VIEW_TAC&part=1&title=26)
is the official current-rule reference. For a full 1990-present rule
timeline, the 1990s rules and every intervening Texas Register adoption would
need a separate archival review. This memorandum does not claim a verified
year-by-year history of the numerical ratios before 2003.

## Recommended use in the project

1. **For a current count of licensed slots:** use HHSC `TOTAL_CAPACITY` by
   county and operation/care type. Report center counts and capacity
   separately, with the retrieval date and active-status filters. Keep
   school-age and before/after-school categories separate from the main
   child-care-program center series.
2. **For current site-reported enrollment:** use TDA CACFP program-year
   records as a clearly labeled subset. Crosswalk `SiteLicenseNumber` to
   HHSC `OPERATION_NUMBER`, test for multiple TDA sites per operation, and
   report the subset's coverage against the HHSC universe. Do not call this
   all-center enrollment.
3. **For an actual subsidy-service trend:** use TWC CCBN annual
   `KPD by Provider Type` for licensed-center average daily counts. Label the
   Gulf Coast workforce-area geography and CCS subsidy population; do not
   relabel it Harris County or all children in care. The annual `Total Kids`
   measure is unduplicated across provider types, not a center-only count.
4. **For subsidized children associated with Harris County families:** use
   ACF-801 county/ZIP data, explicitly labeling it family/residence
   geography, and do not attach it to facilities without a provider-level
   child count.
5. **For the QCEW/OEWS comparison:** present the three measures side by side
   (industry employer establishments/jobs, occupation workers, licensed
   operations/capacity) and explain their different universes. Do not
   multiply QCEW or OEWS employment by the current ratio table to claim
   historical children served.
6. **For 1990-present historical center capacity/enrollment:** request
   archived permit capacities and operation status from HHSC, and provider-
   level CCS attendance/enrollment history from TWC if a restricted
   administrative extract is feasible. Until then, identify the historical
   all-center series as unavailable rather than filling it with ratio-based
   estimates.

## Source links

- HHSC [operations dataset](https://data.texas.gov/d/bc5r-88dy)
- HHSC [Child Care Regulation Statistics and Data Book](https://www.hhs.texas.gov/about/records-statistics/data-statistics/child-care-regulation-statistics)
- HHSC [Minimum Standards](https://www.hhs.texas.gov/providers/child-care-regulation/minimum-standards)
- Texas Open Data / TDA [2023-24 CACFP site file](https://data.texas.gov/d/kpi2-kf42),
  [2024-25 site file](https://data.texas.gov/d/mjnz-xwcy), and
  [2025-26 site file](https://data.texas.gov/d/py3b-tqc9)
- TWC [Child Care by the Numbers](https://www.twc.texas.gov/data-reports/child-care-numbers)
  and [monthly workbook](https://www.twc.texas.gov/sites/default/files/ccel/docs/child-care-numbers-data-monthly.xlsx) /
  [annual workbook](https://www.twc.texas.gov/sites/default/files/ccel/docs/child-care-numbers-data-annual.xlsx)
- TWC [Child Care Data, Reports and Plans](https://www.twc.texas.gov/programs/child-care/data-reports-plans)
- TWC [Texas Child Care Deserts by ZIP Code](https://www.twc.texas.gov/sites/default/files/ccel/docs/child-care-desert-by-zip-code.xlsx)
- Texas SOS [current TAC rules portal](https://texas-sos.appianportalsgov.com/rules-and-meetings?chapter=746&interface=VIEW_TAC&part=1&title=26)
- Texas Human Resources Code [Chapter 42](https://statutes.capitol.texas.gov/Docs/HR/htm/HR.42.htm)
