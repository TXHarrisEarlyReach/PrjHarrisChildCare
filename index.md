# PrjHarrisChildCare

We analyze two data sources QCEW for employment and establishment
counts, and OEWS for the distribution of hourly wages of child care
workers.

## COVID-19 and Child Care in Harris County

To help address the following question:

- How did ER address negative COVID-19 impacts for child care business
  owners?
- Did ER have any impacts on the labor market for child care locally?
- Did ER strengthen the local child care market?
- Would expanding ER improve the viability of the local child care
  market?
- Did ER have any impacts on child care deserts?

We discuss the trends in child care employment and center count in
Harris County, before, during, and after the COVID-19 pandemic. These do
not address the question of how ER impacted the treated centers, but
puts the scale and the timing of the ER program in the context of the
larger impact that COVID-19 had on the child care sector in Harris
County.

Our results are based on the analysis of QCEW and OEWS data, and our
analysis details and tables and figures are contained in the following
articles pages:

- [Hourly
  wages](https://txharrisearlyreach.github.io/PrjHarrisChildCare/articles/hourly_wage.html)
- [Monthly
  employment](https://txharrisearlyreach.github.io/PrjHarrisChildCare/articles/monthly_employment.html)
- [Quarterly
  establishments](https://txharrisearlyreach.github.io/PrjHarrisChildCare/articles/quarterly_establishments.html)
- [Workers per
  establishment](https://txharrisearlyreach.github.io/PrjHarrisChildCare/articles/quarterly_worker_per_establishments.html)

## Data Sources

See our reference pages for four datasets:

- [Monthly QCEW employment
  data](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/texaslmi_qcew_month_employment.html)
- [Quarterly QCEW establishments and wages
  data](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/texaslmi_qcew_quarter_establishmentswages.html)
- [Texas OEWS childcare
  wages](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/bls_oews_texas_childcare_wages.html)
- [Houston MSA OEWS childcare
  wages](https://txharrisearlyreach.github.io/PrjHarrisChildCare/reference/bls_oews_houston_msa_childcare_wages.html)

### QCEW

QCEW (Quarterly Census of Employment and Wages) filtered to [NAICS
624410](https://www.naics.com/naics-code-description/?code=624410),
“Child Care Services,” and for Harris County specficially.

From NAICS website:

- 624410 - Child Day Care Services: This industry comprises
  establishments primarily engaged in providing day care of infants or
  children. These establishments generally care for preschool children,
  but may care for older children when they are not in school and may
  also offer pre-kindergarten and/or kindergarten educational programs.
- [QCEW](https://www.bls.gov/cew/overview.htm): The Quarterly Census of
  Employment and Wages (QCEW) program publishes a quarterly count of
  employment and wages reported by employers covering more than 95
  percent of U.S. jobs available at the county, state, and national
  levels by detailed industry.
- Unemployment insurance is data source: QCEW produces a comprehensive
  tabulation of data on the number of establishments, monthly employment
  and quarterly wages for workers covered by State unemployment
  insurance (UI) laws and Federal workers covered by the Unemployment
  Compensation for Federal Employees (UCFE) program.
- What is an [establishment vs a
  firm](https://www.bls.gov/opub/hom/cew/concepts.htm): Establishments
  are typically at one physical location and engaged in one, or
  predominantly one, type of economic activity for which a single
  industrial classification may be applied. An establishment is in
  contrast to a firm, or a company, which is a business and may consist
  of one or more establishments, where each establishment may
  participate in a different predominant economic activity.

### OEWS

OEWS (Occupational Employment and Wage Statisticss) filtered to [SOC
39-9011](https://www.bls.gov/oes/2023/may/oes399011.htm), “Child Care
Workers,” filtered to Texas for a longer time span, and just the
Houston/Harris-County for more recent year information. We complement
these information with BLS CPI-U to generate real wages from the nominal
wages in OEWS. These data includes mean, median, and key quantiles of
hourly wages.

From BLS website:

- [39-9011 Childcare
  Workers](https://www.bls.gov/oes/2023/may/oes399011.htm): Attend to
  children at schools, businesses, private households, and childcare
  institutions. Perform a variety of tasks, such as dressing, feeding,
  bathing, and overseeing play. Excludes “Preschool Teachers, Except
  Special Education” (25-2011) and “Teaching Assistants, Preschool,
  Elementary, Middle, and Secondary School, Except Special Education”
  (25-9042).
- [Wages](https://www.bls.gov/opub/hom/oews/concepts.htm): The OEWS
  program annually publishes employment and wage estimates by occupation
  for wage and salary jobs in nonfarm establishments in the United
  States.
- Survey: The OEWS survey measures employment and wages by occupation
  for wage and salary employees in nonfarm establishments. The survey
  excludes most of the agricultural sector, private household employers,
  and the self-employed.
- [Sample](https://www.bls.gov/oes/methods_24.pdf): The OEWS survey is a
  cooperative effort between the Bureau of Labor Statistics (BLS) and
  the state workforce agencies (SWAs). BLS funds the survey and provides
  the procedures and technical support, while the SWAs collect most of
  the data. OEWS estimates are constructed from a probability sample of
  about 1.1 million establishments. Each year, 2 semiannual panels of
  approximately 186,000 to 189,000 sampled establishments are contacted,
  one panel in May and the other in November. Responses are obtained
  online or by mail, email, telephone, or personal visit. For a given
  panel, most sampled establishments initially receive a letter or email
  with instructions for reporting their data electronically. At
  approximately 4-week intervals, nonrespondents receive up to three
  additional mailings of a survey questionnaire or letter with
  instructions for reporting electronically. Nonrespondents may also be
  contacted by phone or email. For more information about OEWS data
  collection, see the OEWS survey respondents webpage.
