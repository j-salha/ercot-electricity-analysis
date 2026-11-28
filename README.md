# ERCOT Electricity Prices, Demand, and Weather (2025)

## Project Overview

This project examines the relationship between electricity demand, weather conditions, and wholesale electricity prices in the Electric Reliability Council of Texas (ERCOT) market during 2025.

Using hourly electricity demand, wholesale settlement prices, and NOAA weather observations, I built an integrated dataset and used Python, SQL, econometric modeling, and Tableau to investigate when electricity prices rise and what conditions are associated with unusually large price spikes.

**Research Question:** How do electricity demand and extreme weather relate to wholesale electricity prices in ERCOT, and when does grid stress coincide with unusually large price spikes?

## Interactive Dashboard

[View the Tableau Public Dashboard](https://public.tableau.com/views/ElectricityPricesDemandandWeatherinERCOT2025/AveragePricebyMonth?:language=en-US&publish=yes&:display_count=n)

The dashboard explores monthly electricity prices, hourly price patterns, demand and temperature relationships, and the frequency and magnitude of price spikes.

## Data and Preparation

The analysis combines:

- **ERCOT electricity demand:** 8,760 hourly observations for 2025.
- **ERCOT wholesale settlement prices:** 15-minute settlement prices for the HB_HOUSTON hub, aggregated into hourly averages.
- **NOAA weather data:** Hourly temperature observations from stations in Houston, Austin, and Dallas-Fort Worth.

The final analysis dataset contains **8,638 hourly observations and 11 variables**.

Key preparation steps included:
- Aggregating four 15-minute settlement intervals into hourly prices.
- Matching hourly demand and prices using delivery date, delivery hour, and repeated-hour indicators.
- Aligning weather observations with ERCOT delivery hours, accounting for daylight saving time.
- Constructing a regional temperature measure using the average of available city-station observations, requiring at least two stations.
- Creating a price-spike indicator using the 95th-percentile full-year price threshold of **$73.38/MWh**.

## Methods and Tools

**Python**
- Data cleaning, merging, and transformation with pandas and NumPy.
- Exploratory data analysis and visualization.
- OLS regression with hour and month controls.
- Quadratic temperature modeling.
- Logistic regression for price-spike analysis.
- Heteroskedasticity and autocorrelation-consistent (HAC) standard errors.
- Held-out model evaluation.

**SQL / SQLite**
- Monthly price summaries.
- Monthly price-spike frequency.
- Peak versus non-peak comparisons.
- Temperature and delivery-hour aggregations.
- Identification of the highest-price observations.

**Tableau Public**
- Interactive dashboard development.
- Visualization of price trends, demand relationships, and price spikes.

## Key Findings

1. **Electricity prices were substantially higher during evening peak hours.** Average prices were $49.23/MWh during the defined peak period (delivery hours 17–22), compared with $27.72/MWh during non-peak hours.

2. **Price spikes were concentrated in evening hours.** The price-spike rate was 14.95% during peak hours versus 1.78% during non-peak hours.

3. **The relationship between temperature and electricity demand was nonlinear.** A quadratic model identified a U-shaped relationship, with estimated demand reaching a minimum around 15.9°C. In a within-year held-out evaluation, the quadratic model substantially outperformed a controls-only model.

4. **Weather added statistically significant but modest explanatory power to the electricity price model.** Adding temperature terms increased model R-squared from approximately 0.154 to 0.161.

5. **The largest price spikes did not always occur at the highest demand levels or most extreme temperatures.** The two largest hourly prices occurred on April 7 ($1,560.67/MWh) and May 16 ($1,510.82/MWh).

## Limitations

- The analysis covers one calendar year, 2025, and one settlement hub, HB_HOUSTON. The hub price should not be interpreted as an ERCOT-wide average.
- Regional temperature is an unweighted average of three city weather stations, not a comprehensive measure of weather across the ERCOT grid.
- 122 hours were excluded from weather-based analysis because sufficient station observations were unavailable.
- Generation availability, fuel costs, transmission congestion, and other supply-side factors were not included. Therefore, the results identify associations rather than establish causal explanations for price spikes.
- The held-out model evaluation uses a random, month-stratified split rather than a strictly chronological forecasting test.

## Repository Contents

- notebooks - Python analysis notebook.
- data - Cleaned hourly CSV dataset and SQLite database.
- sql - SQL queries used for analysis.
- tableau - Packaged Tableau workbook.

## Technologies

Python | pandas | NumPy | statsmodels | SQLite | SQL | Tableau Public | Econometrics | Data Visualization

## Data Sources

Electricity demand data obtained from [ERCOT – Historical Hourly Load Data](https://www.ercot.com/gridinfo/load/load_hist).

Wholesale electricity price data obtained from [ERCOT – Settlement Point Prices](https://www.ercot.com/mp/data-products/data-product-details?id=NP6-785-ER).

Historical temperature data obtained from [NOAA – Global Historical Climatology Network Hourly (GHCNh)](https://www.ncei.noaa.gov/products/global-historical-climatology-network-hourly).
