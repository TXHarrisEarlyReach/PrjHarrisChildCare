# Analysis

## Analyze the patterns and trends in HCER employment, before and after COVID-19

Create a file in vignetttes called, monthly_employment.Rmd

Using `data/texaslmi_qcew_panel_month_employment.rda`, study the changes in employment before and after covid. Do the following three analyses:

Note these two key dates: the start of the Early Reach (ER) program, which is June of 2023; and another date which is March 2020, that is when the "Stay Home, Work Safe" order was issued in Harris county

Also note these four time-frames:
- Jon Lindsay	Republican	Jan. 1, 1975 – Dec. 31, 1994	Longest-serving County Judge in Harris County history; chose not to seek re-election in 1994.
- Robert Eckels	Republican	Jan. 1995 – Mar. 6, 2007	Elected in 1994, 1998, 2002, and 2006; resigned mid-term in March 2007 to join a law firm.
- Ed Emmett	Republican	Mar. 6, 2007 – Dec. 31, 2018	Appointed to succeed Eckels in 2007; won elections in 2010 and 2014 before losing in 2018.
- Lina Hidalgo	Democratic	Jan. 1, 2019 – Dec. 31, 2026	First woman and first Latina elected County Judge; did not seek a third term in 2026.

### Part A

Part A: Time series plots, and discussion of changes.

1. Plot the time-series month by month pattern for employment in Harris County child care services, from the start of the dataset until the most recent observation. 
2. Shade background colors by the timeframes of the four county judges
3. Put in a vertical red line to indicate the start of the Early Reach (ER) program in June 2023, and also a vertical black line to indicate the "Stay Home, Work Safe" order in March 2020.
4. draw a horizontal line, matching the level of employment just before the COVID-induced fall, this line should start at the month right before the covid-19 fall, and then extend until the most recent observation, so we can see when the employment level returns to the pre-COVID level.
4. Create two plots, one including all the time periods, and one just for months since 2016 (most recent 10 years)

In the second plot, I want to add in two numbers to the plot directly:

1. First compute the percentage fall in the employment count from just before the COVID-induced fall to the lowest point during the pandemic, as well as the number in thousands of the fall.
2. Compute the earliest month when the employment count returned to the pre-COVID level.
3. On the chart, at the appropriate spots, show these two statistics, and use perhaps text annotation and arrow to point to the relevant points on the time series, the drop text could point to the bottom of the employment fall, and the reocvery months required could point to the month when employment returned to the pre-COVID level.

Provide text discussing these two key statistics.