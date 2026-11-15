
-- ERCOT 2025 Electricity Analysis
-- SQL queries using the hourly_ercot table
-- Database: ercot_project.db

-- 1. Monthly electricity prices
SELECT
    Month,
    ROUND(AVG(Hourly_Price), 2) AS Average_Price,
    ROUND(MIN(Hourly_Price), 2) AS Minimum_Price,
    ROUND(MAX(Hourly_Price), 2) AS Maximum_Price
FROM hourly_ercot
GROUP BY Month
ORDER BY Month;


-- 2. Monthly price spike frequency
SELECT
    Month,
    COUNT(*) AS Total_Hours,
    SUM(Price_Spike) AS Spike_Hours,
    ROUND(100.0 * SUM(Price_Spike) / COUNT(*), 2) AS Spike_Rate_Percent
FROM hourly_ercot
GROUP BY Month
ORDER BY Month;


-- 3. Peak versus non-peak hours
SELECT
    CASE
        WHEN Peak_Hour = 1 THEN 'Peak'
        ELSE 'Non-Peak'
    END AS Period,
    COUNT(*) AS Total_Hours,
    ROUND(AVG(Hourly_Price), 2) AS Average_Price,
    ROUND(AVG(ERCOT), 2) AS Average_Demand_MW,
    SUM(Price_Spike) AS Spike_Hours,
    ROUND(100.0 * SUM(Price_Spike) / COUNT(*), 2) AS Spike_Rate_Percent
FROM hourly_ercot
GROUP BY Peak_Hour
ORDER BY Peak_Hour;


-- 4. Average demand and price by temperature
SELECT
    ROUND(Regional_Temp_C, 0) AS Temperature_C,
    COUNT(*) AS Total_Hours,
    ROUND(AVG(ERCOT), 2) AS Average_Demand_MW,
    ROUND(AVG(Hourly_Price), 2) AS Average_Price
FROM hourly_ercot
GROUP BY ROUND(Regional_Temp_C, 0)
ORDER BY Temperature_C;


-- 5. Average price and demand by delivery hour
SELECT
    Delivery_Hour,
    ROUND(AVG(Hourly_Price), 2) AS Average_Price,
    ROUND(AVG(ERCOT), 2) AS Average_Demand_MW,
    SUM(Price_Spike) AS Spike_Hours
FROM hourly_ercot
GROUP BY Delivery_Hour
ORDER BY Delivery_Hour;


-- 6. Top 10 highest hourly electricity prices
SELECT
    Date,
    Delivery_Hour,
    Hourly_Price,
    ERCOT AS Demand_MW,
    Regional_Temp_C,
    Price_Spike
FROM hourly_ercot
ORDER BY Hourly_Price DESC
LIMIT 10;
