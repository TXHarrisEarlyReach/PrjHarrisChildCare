# Data-raw

Raw source files, source-processing scripts, and prompts/instructions for
building the package datasets.

## Prompts and instructions

### AIS 2026-12-22 09:43:43

Understanding the underlying data:

- Trace through `data-raw` and `data` files and how we got the original files, what does Average Weekly Wage mean? How was this number computed, and importantly, what is the corresponding number of hours? if I want to compute average weekly hourly wages, what is the right division to do.
- For example, if we have 153 for average weekly wage, and we divide that by 40, that is only 3.825, that can not be the hourly wage, that is way too low, so what is the average weekly hours worked corresponding to average weekly wages, where does this variable come from.
- Additionally, what does the total wages column come from, if we multiple 7198*153, which i the average weekly wage times average employment, we would get only 1,101,294, which is far from the 14 million number in the first row, I could multiply our 1.1 million by 12, for 3 months and 4 weeks per month, then we have: 13,215,528, which is also not the total wage, althogh close, maybe this is just due to not every quarter has 12 months? Anyway, what total wages means needs to be precisely defined.

Check into these issues, look at the qcew and texas-lmi underlying data
sources, and document how average weekly wage, total wages, and average
weekly hours are computed. And keep these documentation in details in the
present markdown file, but also keep the key information in the data.R
documentation for variables. At the moment, the variables are not transparent
at all, very confusing.

Do not delete these.

### AIS 2026-12-22 10:02:47

Can you go download all possible oews data for chidlcare workers, and include
that as an additional file in `data-raw`. In particular, I want to get the
hourly wage for child care workers in harris county at the most granular time
level possible, and construct time-series on hourly wages.

### AIS 2026-12-22 12:40:48

Rename `data-raw/20261222_bls_oews.r`, which is a download script, with the
download wording as suffix: `data-raw/20261222_bls_oews_download.r`. Running
this file generate `data-raw/20261222_bls_oews.csv`.

Check is the OEWS data inflation-adjusted, if they are not, need to adjust
them to 2026 price level. search carefully to find out about this. If already
inflation-adjusted mark in notes very very carefully.

Create a md file `data-raw/20261222_bls_oews.md` to keep track of all detailed
data download and variable definition and other documentations. Similarly,
migrate documenntation in readme for the qcew file as well to
`data-raw/20261222_qcew.md` so that that keeps track of all data variable
details.

Clean up so that the `data-raw/README.md` file contains only my prompts and
instructions along with very succint information on the r and csv files.

### AIS 2026-12-22 12:51:13

Building on the `data-raw/20261222_bls_oews.csv` file, generate two files for
the `data` folder: one for texas-wide wage, and one for harris-county only
wages. The former has a longer time span, and the latter a shorter time-span.

1. file one is at the state x year level, containing texas-wide wage data.
2. file two is at the region x year level containing Harris County-only
   wages. note that the region including harris county is different in each
   year, so just find the region with harris county in it.

Include documentation for these inside the the `R/data.R` file, with
complete and detailed documentation on file and variable definitions and
sourcing, and where the original sources where, similar to how other files
are documents.

### AIS 2026-12-23 06:35:45

Is there any source that provides information on the number of children served by these childcare workers and establishments? Or the number of licensed spots at these centers? 

- Look for related public sources, administrative sources
- look at texas government, and harris county government site
- Look at published research papers to find potential source mentions
- Is there any estimates that we can put on the number of children served based on rules related to how many children per childcare worker, so since we know the number of child care workers, we can approximate/estimate the legal upper bound at least of children served by these establishments?
- Did any potential rules, requierments change over time?

home-based I assume will be hard to find, given that the oews and qcew data focus on establishments rather than individual home-based providers, focus on center-based childcare establishments and the number of children served there. Or whatever qualifies as establishment by QCEW and OEWS accounting, so that we are looking at the same set of establishment/centers, teachers, and children served over time.

Store al the information you find, in great details into `data-raw/20261223_childserved.md` file.

## Files

- `20261222_texaslmi_qcew.xlsx`: downloaded Texas LMI QCEW workbook; see
  `20261222_texaslmi_qcew.md`.
- `20261222_texaslmi_qcew.r`: builds the package QCEW datasets.
- `20261222_bls_oews_download.r`: extracts Texas childcare-worker estimates
  from supplied BLS OEWS archives and writes `20261222_bls_oews.csv`.
- `20261222_bls_oews.csv`: combined Texas OEWS source extract.
- `20261222_bls_cpi_may.csv`: BLS May CPI-U lookup used for 2026-dollar
  conversions.
- `20261222_bls_oews.r`: builds the Texas and Houston MSA package datasets
  from the OEWS and CPI CSVs; see `20261222_bls_oews.md`.


##