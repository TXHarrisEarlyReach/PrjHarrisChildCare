# Analysis

Note these two key dates: the start of the Early Reach (ER) program, which is June of 2023; and another date which is March 2020, that is when the "Stay Home, Work Safe" order was issued in Harris county

Also note these four time-frames:
- Jon Lindsay	Republican	Jan. 1, 1975 – Dec. 31, 1994	Longest-serving County Judge in Harris County history; chose not to seek re-election in 1994.
- Robert Eckels	Republican	Jan. 1995 – Mar. 6, 2007	Elected in 1994, 1998, 2002, and 2006; resigned mid-term in March 2007 to join a law firm.
- Ed Emmett	Republican	Mar. 6, 2007 – Dec. 31, 2018	Appointed to succeed Eckels in 2007; won elections in 2010 and 2014 before losing in 2018.
- Lina Hidalgo	Democratic	Jan. 1, 2019 – Dec. 31, 2026	First woman and first Latina elected County Judge; did not seek a third term in 2026.

## Analyze the patterns and trends in HCER employment, before and after COVID-19

Create a file in vignetttes called, monthly_employment.Rmd

Using `data/texaslmi_qcew_month_employment.rda`, study the changes in employment before and after covid. Do the following three analyses:

### Figure 1

Plot 1: Time series plots, and discussion of changes.

1. Plot the time-series month by month pattern for employment in Harris County child care services, from the start of the dataset until the most recent observation. 
2. Shade background colors by the timeframes of the four county judges
3. Put in a vertical red line to indicate the start of the Early Reach (ER) program in June 2023, and also a vertical black line to indicate the "Stay Home, Work Safe" order in March 2020.
4. draw a horizontal line, matching the level of employment just before the COVID-induced fall, this line should start at the month right before the covid-19 fall, and then extend until the most recent observation, so we can see when the employment level returns to the pre-COVID level.
4. Create two plots, one including all the time periods, and one just for months since 2016 (most recent 10 years)

### Figure 2

In the second plot, I want to add in two numbers to the plot directly:

1. First compute the percentage fall in the employment count from just before the COVID-induced fall to the lowest point during the pandemic, as well as the number in thousands of the fall.
2. Compute the earliest month when the employment count returned to the pre-COVID level.
3. On the chart, at the appropriate spots, show these two statistics, and use perhaps text annotation and arrow to point to the relevant points on the time series, the drop text could point to the bottom of the employment fall, and the reocvery months required could point to the month when employment returned to the pre-COVID level.

Provide text discussing these two key statistics.

### Table 1

1. Compute, during each of the four county-judge eras, the average per-month increase in employment for child ear, as well as the total total percentage increase and the number increase from start to end. include these statistics on the chart itself, but also in the write-up, as a table.

The table can have the following structure, Each row represents a county-judge era

- Column 1 is the county judge name, below the judge name, put the start and end year/month.
- Column 2 is employment count at the start
- Column 3 is employment count at the end
- Column 4 is total percentage increase from start to end
- Column 5 is total average monthly increase from start to end

This table can come as a table we present after Figure 1 and Figure 2. So overall, this file has 2 figures and 1 table. Include discussion verbal descriptions of what is in the table in the text below. 

## Analyze the patterns and trends in OEWS wage data, before and after COVID-19

We have annual hourly wage information average, for texas for many years from oews, from `data/bls_oews_texas_childcare_wages.rda`. Generate a vignette file titled `vignettes/hourly_wage.Rmd`.

Do a figure and the table using the OEWS wage data, since this is annual, not monthly, we don't have to mark out the timing of COVID and Early Reach, just time series is enough. 

The plot includes:

1. A texas average line for more years
2. A houston regional line for the limited years
3. We draw a line for $15 dollar wage as horizontal reference.

Generate a table that shows the statistics in the figure, and also generate the figure. 

Mark clearly that there are price-inflation-adjusted based on 2026 prices.

In the document, clearly explain the data sources.

Add to the plot, in addition to the main lines, replace the mean, by median, 25th 75th, and 10th and 90th percentile lines, with appropriately sort of colored scheme to be able to see the colors more clearly. Something like a differently colored line for mean, and then a set of line with similar color scheme but different specific colors for the other percentiles.

Actually for the plot, do two separate subplots, on the left and on the right, with the left subplot showing the texas average lines and the right subplot showing the houston regional lines. Since the houston timeframe is much shorter, should be taking up less space horizontally for the subplot.

And then have this common horizontal 15 dollar wage line common in both charts, and shared y-axis plots for both charts.

Explain also where the wage data really comes from, whose wage is it computing? Is this the wage for childcare teachers, or also administrativers, and also managers? The average wage is over 15 dollars, which seems too high. Is this because it's include non-teacher wages, wwhat is the literature on what is teachers' wages vs wages of others in this particular sector.

Also put in the veritcal lines, for the March 2020 onset of COVID-19, to visually indicate the timing of the pandemic in the plots, and the Early Reach implementation if applicable, the same two months as marked in the other chart.

The 15 dollar horizontal linke can be darker and more clear, that it marks out 15 dollars

Need to add in shading by Judge tenure like in the employment chart.

Generate an extra table at the end, similar to employment table.

- Column 1 is the county judge name, below the judge name, put the start and end year/month.
- Column 2 is wage at the start
- Column 3 is wage at the end
- Column 4 is total percentage change from start to end
- Column 5 is total average annual percentage change from start to end

Also update the employment table so that the last column is percentage change.

Provide a discussion of if 15 dollar hourly wage is higher than prior median and average texas-wide, but recently mean and median in Texas are still below, but in the Harris county region (Define this regional idea clearly) the wage levels are different. Discuss this in the context if 15 dollar is high or not for harris county childcare workers wages.

In the tables, keep the contents as they are, but in the figure, there are too many lines, to reduce confusion, just keep the 10th, 90th and the median, do not keep the mean or the 25th and 75th percentiles. 

Actually for `Table 1: Annual hourly wage estimates`, show the texas wide results in one table, and show the Harris County results in a separate table, to make it easier to read. 

Additionally, generate two sets of tables, the first set using nominal wages, and the second set using inflation-adjusted real wages. Mark the tables very clearly, so that we can reference and discuss both. 

### 2026-12-22 19:24:02, Additional instructions of OEWS wage analysis.

For the 90th and 10th percentiles, use the same color shading, but different line paterns. 

Actually, I am confused about something, I think rather than plotting a straight horizontal line for 15 dollars, we need to use the CPI adjustment, and adjust the 15 dollar in each year, because 15 dollars in year 2020 is worth a different amount than 15 dollars in 2026, because of inflation. So if we want to plot a $15 wage line, we have two versions. 

So actually for the figure do two versions: 

1. the first version uses the nomial wages for all, do not do price adjustments, then we can use the $15 dollar wage, because that actually makes sense. 
2. If we do price adjustment, we must adjust the 15 dollar in each year with the same price-adjustment for each year.

Actually, create an additional column in the nomial wages table, and compute how much higher is 15 dollars compared to the $15 wage, for each year, so this would be percentage difference, the gap is a positive, if 15 dollar is higher, it is negative, if this is lower.

So overall:

- 2 charts, one in nominal wages with a straight $15 line, and one in inflation-adjusted real wages with the CPI-adjusted $15 line.
- 2 tables for Texas-wide results, one in nominal wages and one in inflation-adjusted real wages. The nominal wages table should include the additional column showing the percentage difference compared to the $15 wage.
- 2 tables for Harris County results, one in nominal wages and one in inflation-adjusted real wages. The nominal wages table should include the additional column showing the percentage difference compared to the $15 wage.
- 1 additional table for Harris county vs Texas-wide results, showing the percentage wage gap for each year and each percentile, and mean. where a positive number indicates Harris County wages are higher, and a negative number indicates they are lower.
- for the `Table 2: Wage changes across county-judge eras` table, generate two verisons, based on real and nomial wages. and generate an overall row with all the changes from the first to the last year of data. 

Given these report findings:

1. Paragraph one, 2022 median comparison, Nationa, Texas vs Harris County: One finding is that Harris county wages seem higher than Texas-wide wages across most years and percentiles. And also use 2022 texas wide data, to compare was texas median below or above national median in 2022, using nominal wages. This is the first fact, we put texas in national context, and houston in texas context, even though dates are incomplete. But I think Texas might be slightly higher than national, and houston might be higher than texas if we use 2022 data, comparing median, we have information from all three sources. This is the first discussion. 

2. Both mean and median wage increased in Harris county as well as texas it seems, got much closer to 15 dollar. 15 dollar at the time of the policy discussion was much higher than houston wage, say what percentage, but by 2025, due to inflation and the 2022 to 23 increase in real wage, 15 dollar is just matching the median, much higher than 25th and 10th percentile bust just matching the median and the mean. By 2025, both texas and harris county median childcare wages very close to 15 dollar.

### 2026-12-22 19:46:01, final conclusion based on actual data

Chart and table addition and changes:

- Create a new chart and corresponding table: Using the 2025 median real wage as the benchmark, do a char thtat shows for each earlier year, percentage deviation in the median real wage compared to the 2025 median real wage. How much did median real wage increase? 
- Create another chart that shows year by year percentage change in median wage. 
- Have a table that shows the year by year percentage change in median wage, as well as percentage change vs the 2025 median wage.
- for "Tables 6-7: Wage changes across county-judge eras", use median, not mean wages.

Summary conclusion:

The prior conclusion I proposed was incorrect, given the actual data finding you, have, now we adjust the two key conclusions, points, that we just made:

1. 2022 median comparison, National, Texas vs Harris County.

- Fact 1: The 2022 median wages nationally from ACS (get citation) is similar to the Texas, and Houston medians. Although Texas is slightly lower than the national median, Houston is slightly lower than the Texas median. 
 
2. Changes in wages over time

- Fact 2: real wage increase between 2019 to 2025 in texas, and increase over longer span

Nominal median wage has increased significantly in recent years, but real wage has not. Median wage in 2019 was $13.28 for texas and in 2025 is $14.31 for texas. there was a drop in 2022 to $12.97, In Houston we don't have pre-2022 data, we see similar number as state-wide numbers, from median of $12.74 in 2022 (the dip year) to $14.80 in 2025. Looking further back, real median wage was even lower in texas in earlier years.

- Fact 3: there was a pandemic year dip

There was a drop in 2022 to $12.97, In Houston we don't have pre-2022 data, we see similar number as state-wide numbers, with median $12.74 in 2022 (the dip year) increasing and stabilizing in 2023 to 2025.

3. 15 dollar benchmark, 15 dollar wage is no longer a high target.

- Fact 4: In 2019, 15 dollar nomial was was 48% above the median wage, but in 2025 it is only 9 percent higher in texas overall. In Harris county, in the 2022 dip year, just before early rach start 15 dollar was 35 percent higher than the median wage, but it is only 5.6 percent more in 2025

State the four facts as the key finding of this document at the top of the document, provide a well-written and clear and succincent set of these four facts discussion, rely on the structure of my languages and statements here, make it smoother and connectd, but still state explicitly as 4 facts.

## Analyze Establishment trends for QCEW data

Follow what we did for `vignettes/monthly_employment.Rmd`, but instead of monthly employment, study quarterly establishment results.  Creat a file `vignettes/quarterly_establishments.Rmd` and structure the analysis similarly, focusing on trends and changes in establishment counts over time. Generate the same set of tables and figures, but now replace the variable of interest with establishment counts, use the `data/texaslmi_qcew_quarter_establishmentswages.rda` data.

### Additional results and write up

Compute several key stats:

1. We have flat establishment count between the onset of the COVID-19 quarter and the start of the Early Reach (ER) program, counting the gap in quarters between them, compute for the same number of month prior to the COVID onset quarter, for changes in the number of establishments.
2. Also compute the exact change in the number of establishment in the month immediately following the onset of the COVID-19 quarter.
3. Also compute the increases in the number of establishments after ER start, it plateaued after several quarters, how much did it increase during the increase period.

Key factual findings (brint the three stats above into the finding discussions below)

Fact 1. in Contrast to employment, from QCEW data, there was no sharp fall in child care establishment

Fact 2, Prior to the onset of the covid quater, the number of child care establishments had been steadily increasing, the covid onset up ton the start of ER, was a period that broke the trend, because it was flat with no growth. 

Fact 3, there was a rise after ER start leading to an increase in about 25 establishments over several quarters, and stable afterwards. The entire Lina Hidalgo era, saw an increase of 50 establishments overall (from Q1 or 2019 to Q2 of 2026), half that increase came before the 2nd quarter of 2020, and half of that in the quater happened right after ER start. Establishment count increased from 876 to 926 during Lina Hildalgo, 5.7 percent overall. This is a slow down form the Ed Emmett era, which saw early care centers increase from 770 to 870, with quarterly increase of 0.27%.

These key findings, should be discussed in details in the main text around tables and figures, but should also be succincintly and clearly stated, using my language as template at the beginning of the results section.

## Analyze worker per establishment. 

We have from the `vignettes/quarterly_establishments.Rmd` analysis the number of establishments per quarter. And we analyzed in `vignettes/monthly_employment.Rmd` the number of workers per month. Both in Harris county. 

Now we want to analyze the quarterly number of childcare workers per establishment in Harris County. That should be obtained by a simple division. Actually, go back to the original `data-raw/20261222_texaslmi_qcew.r`, and add this in to the `data/texaslmi_qcew_quarter_establishmentswages.rda` data generation, and corresponding documentation inside `R/data.R` file. 

Generate figures and tables for `vignettes/quarterly_worker_per_establishments.Rmd` to mimic the figure and table structure in `vignettes/quarterly_establishments.Rmd` and using `data/texaslmi_qcew_quarter_establishmentswages.rda` as an input. Discuss the findings in each section, and summarize the findings at the top of the file.

## Functioalization

Go through the work that we just did, to generate these vignettes, are there some tasks that could be shared across the vignette? identify them, create R functions, and put them in R folder, organize under appropriate file names, and provide clear and detailed roxygen documentations, and re-run cite. The site reference page should document the shared functions along with the datasets. Generate small tests for the core functions that deliver the vignette analysis.

## Site building authors, 2026-12-23 06:09:31

For the Development coauthor team, right now it is just `person("Fan", "Wang", email = "fanwecon@gmail.com",`, but include also the names, Yuwei Zhang, Zachary Hough, Griselda Barcenas, Coleen Carlson, David J. Francis, Willa Friedman, Elizabeth Gregory, Elaine Liu, Itzel Martinez, Fan Wang. These are all faculty and staff at the Univerity of Houston, look for their ORCID and U of Houston ID, fw is the maintaner of the repo though. Make sure all authors are added.

The author names should be alphabetical by last name, and instead of the term "author", should say "UH-ER team". Willa friedman orcid is https://orcid.org/0000-0003-1939-7389. And also Elaine Liu homepage is: https://elaineliuecon.com/.

Create a ER Team tab page with all names alphebetical, and linked to both Orcid if exists, as well as personal webpage. Store all author name info, and orcid id and personal webpage url in a yml file. Use the pkgdown/authors.yml structure to store all authorship information. And create a simple author page building on the yml info.

## Updates building on E. Gregory comments

### 2026-12-27 20:04:36

1. The current vignette files show 4 period breakdown based on judgeship.  In tables where we showed judge-period specific results, keep those, but add after them, decade-based results, not judge based results.

2. The key figures all have shaded behind them relevant periods by judgeship, still shade, but now purely by decades. And show some additioanl x-axis tic marks. So in contrast  to tables, where we keep judge-ship results, the figures will now be replaced decade-based periods shading/coloring. And since these are decade-based, there does not need to be special labeling for them. 

3. Check through all files and discussions, in addition to the judge-period stats discussions, now provide the decade-based stats discussions as well. 

4. By decade, we mean jan of 2020 to current date, Jan of 2010 to Dec of 2019, Jan of 2000 to Dec of 2009, and so on.

Update all vignettes, regen local site.