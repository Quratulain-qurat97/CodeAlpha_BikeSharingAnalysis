# Bike Sharing Data Analysis (SQL)

## Project Overview

This project explores bike-sharing rental data to identify patterns in rental demand and understand how factors such as year, month, temperature, weather conditions, customer type, and weekdays relate to bike rental activity.

The analysis uses SQL to answer six business questions and translate the results into meaningful business insights and recommendations.

## Dataset

**Dataset:** Bike Sharing Dataset  
**Source:** [UCI Machine Learning Repository – Bike Sharing Dataset](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset)

**Dataset details:**
- Location: Washington, D.C., USA
- Period: 2011–2012
- File used: `day.csv`
- Table name: `day`
- Records: 731 daily observations

The dataset contains daily bike rental information, including weather conditions, temperature, humidity, wind speed, and rental counts.

### Important Columns

| Column | Description |
|---|---|
| `dteday` | Date of the rental record |
| `season` | Season code |
| `yr` | Year code |
| `mnth` | Month code |
| `holiday` | Indicates whether the day was a holiday |
| `weekday` | Day of the week (0 = Sunday, 6 = Saturday) |
| `weathersit` | Weather condition code |
| `temp` | Normalized temperature |
| `atemp` | Normalized feeling temperature |
| `hum` | Normalized humidity |
| `windspeed` | Normalized wind speed |
| `casual` | Rentals by casual users |
| `registered` | Rentals by registered users |
| `cnt` | Total daily rentals |

**Note:** Total daily rentals (`cnt`) represent the combined casual and registered rentals.

### Data Quality Checks

Before performing the analysis, I conducted SQL-based data quality checks to assess the dataset's completeness and consistency.

| Validation Check | Result |
|---|---:|
| Total records | 731 |
| Missing dates | 0 |
| Missing weather values | 0 |
| Missing temperature values | 0 |
| Missing casual rental values | 0 |
| Missing registered rental values | 0 |
| Missing total rental values | 0 |
| Duplicate dates | 0 |
| Total rentals | 3,292,679 |
| Casual rentals | 620,017 |
| Registered rentals | 2,672,662 |
| Rental calculation difference | 0 |

**Key Observations**
- No missing values were found in the six checked columns.
- No duplicate dates were identified.
- The total rental count is consistent with the sum of casual and registered rentals.
- The dataset contains 731 daily observations covering 2011–2012.

These checks indicate that the dataset passed the selected completeness, duplicate-date, and rental-total consistency checks. They do not establish that every column is free from invalid or unusual values.

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL

## Business Questions and Analysis

### Q1. Which year had the highest and lowest rental demand?

**SQL Query**

```sql
SELECT
    YEAR(dteday) AS rental_year,
    SUM(cnt) AS total_rentals
FROM bike_sharing_analysis.day
GROUP BY YEAR(dteday)
ORDER BY total_rentals DESC;
```

**Results**

| Year | Total Rentals |
|---|---:|
| 2012 | 2,049,576 |
| 2011 | 1,243,103 |

**Key Findings**
- 2012 recorded the highest rental demand, with 2,049,576 rentals.
- 2011 recorded 1,243,103 rentals.
- Total rentals increased by approximately 64.9% from 2011 to 2012.

**Business Insight**

The substantial increase suggests that overall bike-sharing usage grew considerably in 2012.

**Business Recommendation**

The company could consider increasing bike availability and maintenance capacity to accommodate growing demand. Further investigation into customer growth, service expansion, and seasonal patterns could help explain the increase.

---

### Q2. Which month had the highest and lowest average rentals?

**SQL Query**

```sql
SELECT
    MONTH(dteday) AS month_number,
    MONTHNAME(dteday) AS rental_month,
    ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY
    MONTH(dteday),
    MONTHNAME(dteday)
ORDER BY month_number;
```

**Results**

| Month | Average Daily Rentals |
|---|---:|
| January | 2,176.34 |
| February | 2,655.30 |
| March | 3,692.26 |
| April | 4,484.90 |
| May | 5,349.77 |
| June | 5,772.37 |
| July | 5,563.68 |
| August | 5,664.42 |
| September | 5,766.52 |
| October | 5,199.23 |
| November | 4,247.18 |
| December | 3,403.81 |

**Key Findings**
- June recorded the highest average daily rentals (5,772.37).
- January recorded the lowest average daily rentals (2,176.34).
- June's average was approximately 165.2% higher than January's.
- Demand generally increased from January to June, remained relatively high through September, and declined toward December.

**Business Insight**

Bike-sharing demand varies noticeably throughout the year, with stronger rental activity during the middle months and lower activity toward the beginning and end of the year.

**Business Recommendation**

The company could adjust bike availability, maintenance schedules, and operational capacity according to monthly demand patterns to manage resources efficiently throughout the year.

---

### Q3. How does rental demand change across temperature ranges?

**SQL Query**

```sql
SELECT
    CASE
        WHEN temp < 0.25 THEN 'Cold'
        WHEN temp < 0.50 THEN 'Mild'
        WHEN temp < 0.75 THEN 'Warm'
        ELSE 'Hot'
    END AS temperature_range,
    ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY temperature_range
ORDER BY average_daily_rentals ASC;
```

**Results**

| Temperature Range | Average Daily Rentals |
|---|---:|
| Cold | 1,703.17 |
| Mild | 3,753.80 |
| Hot | 5,430.65 |
| Warm | 5,642.88 |

**Key Findings**
- Warm conditions recorded the highest average daily rentals (5,642.88).
- Cold conditions recorded the lowest (1,703.17).
- Average rentals during Warm conditions were approximately 231.5% higher than during Cold conditions.
- Demand generally increased from Cold to Warm conditions, although Warm recorded a slightly higher average than Hot.

**Business Insight**

Bike rental demand shows a strong association with temperature. Rental activity is substantially higher during warmer conditions, although the Warm category slightly exceeds the Hot category.

**Business Recommendation**

The company could increase bike availability and maintenance capacity during warmer periods. During colder periods, it could adjust fleet allocation to avoid maintaining more available bikes than demand requires.

**Methodology Note:** The temperature ranges are custom categories based on the dataset's normalized `temp` values. They are not official Celsius-based temperature classifications.

---

### Q4. How do weather conditions relate to daily rental demand?

**SQL Query**

```sql
SELECT
    CASE
        WHEN weathersit = 1 THEN 'Clear or Partly Cloudy'
        WHEN weathersit = 2 THEN 'Misty or Cloudy'
        WHEN weathersit = 3 THEN 'Light Rain or Snow'
        WHEN weathersit = 4 THEN 'Heavy Rain or Snow'
        ELSE 'Unknown'
    END AS weather_condition,
    ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY weather_condition
ORDER BY average_daily_rentals ASC;
```

**Results**

| Weather Condition | Average Daily Rentals |
|---|---:|
| Light Rain or Snow | 1,803.29 |
| Misty or Cloudy | 4,035.86 |
| Clear or Partly Cloudy | 4,876.79 |

**Key Findings**
- Clear or Partly Cloudy conditions recorded the highest average daily rentals (4,876.79).
- Light Rain or Snow recorded the lowest (1,803.29).
- Average rentals during clear conditions were approximately 170.5% higher than during light rain or snow.

**Business Insight**

Weather conditions are associated with noticeable differences in bike rental demand. Favorable weather corresponds to higher rental activity, whereas rain or snow corresponds to substantially lower demand.

**Business Recommendation**

The company could use weather forecasts to plan bike availability and staffing, preparing for higher demand during favorable weather and adjusting operational resources when unfavorable weather is expected.

**Limitation:** Weather category 4 (Heavy Rain or Snow) had no observations in the dataset, so no conclusion can be drawn about that category.

---

### Q5. Do casual and registered users respond differently to weather?

**SQL Query**

```sql
SELECT
    CASE
        WHEN weathersit = 1 THEN 'Clear or Partly Cloudy'
        WHEN weathersit = 2 THEN 'Misty or Cloudy'
        WHEN weathersit = 3 THEN 'Light Rain or Snow'
        WHEN weathersit = 4 THEN 'Heavy Rain or Snow'
        ELSE 'Unknown'
    END AS weather_condition,
    ROUND(AVG(casual), 2) AS average_casual_rentals,
    ROUND(AVG(registered), 2) AS average_registered_rentals
FROM bike_sharing_analysis.day
GROUP BY weather_condition
ORDER BY weather_condition;
```

**Results**

| Weather Condition | Average Casual Rentals | Average Registered Rentals |
|---|---:|---:|
| Clear or Partly Cloudy | 964.03 | 3,912.76 |
| Light Rain or Snow | 185.48 | 1,617.81 |
| Misty or Cloudy | 687.35 | 3,348.51 |

**Key Findings**
- Registered users recorded more average daily rentals than casual users across all observed weather conditions.
- Casual rentals decreased by approximately 80.8% between clear conditions and light rain or snow.
- Registered rentals decreased by approximately 58.6% over the same comparison.

**Business Insight**

Casual users appear more sensitive to unfavorable weather conditions, while registered users demonstrate relatively more consistent rental activity. This may indicate differences in usage patterns between occasional and regular customers.

**Business Recommendation**

The company could use targeted promotions during favorable weather to attract casual users and introduce membership incentives to encourage occasional customers to become registered members. Weather-based demand planning could also help optimize bike availability.

---

### Q6. Which weekdays have the highest and lowest average bike rentals?

**SQL Query**

```sql
SELECT
    CASE
        WHEN weekday = 0 THEN 'Sunday'
        WHEN weekday = 1 THEN 'Monday'
        WHEN weekday = 2 THEN 'Tuesday'
        WHEN weekday = 3 THEN 'Wednesday'
        WHEN weekday = 4 THEN 'Thursday'
        WHEN weekday = 5 THEN 'Friday'
        WHEN weekday = 6 THEN 'Saturday'
        ELSE 'Unknown'
    END AS weekday_name,
    ROUND(AVG(cnt), 2) AS average_daily_rentals
FROM bike_sharing_analysis.day
GROUP BY weekday_name
ORDER BY average_daily_rentals ASC;
```

**Results**

| Weekday | Average Daily Rentals |
|---|---:|
| Sunday | 4,228.83 |
| Monday | 4,338.12 |
| Tuesday | 4,510.66 |
| Wednesday | 4,548.54 |
| Saturday | 4,550.54 |
| Thursday | 4,667.26 |
| Friday | 4,690.29 |

**Key Findings**
- Friday recorded the highest average daily rentals (4,690.29).
- Sunday recorded the lowest (4,228.83).
- Friday's average was approximately 10.9% higher than Sunday's.
- Rental demand varies moderately across weekdays, with slightly higher activity toward the end of the week.

**Business Insight**

Bike rental demand varies moderately across weekdays. Friday and Thursday have the highest average demand, while Sunday and Monday have the lowest.

**Business Recommendation**

The company could consider adjusting bike availability and maintenance schedules according to weekday demand patterns, allocating resources efficiently while monitoring lower-demand days.

## Overall Conclusion

The analysis identified several patterns in bike-sharing rental activity across 2011 and 2012.

- **Yearly demand:** Total rentals increased by approximately 64.9% in 2012 compared with 2011.
- **Monthly demand:** June recorded the highest average daily rentals, while January recorded the lowest.
- **Temperature:** Warmer conditions were associated with substantially higher rental activity.
- **Weather:** Clear conditions corresponded to higher rental demand than rain or snow.
- **Customer behavior:** Casual users showed a greater proportional decline in rentals under unfavorable weather conditions than registered users.
- **Weekday demand:** Friday recorded the highest average daily rentals, while Sunday recorded the lowest.

These findings can help a bike-sharing business understand demand patterns, plan operational capacity, and consider customer-focused strategies.

## Limitations

- The analysis uses daily observations from 2011 and 2012, so the findings may not represent current bike-sharing behavior.
- Temperature, feeling temperature, humidity, and wind speed are normalized values rather than direct measurements in their usual physical units.
- Temperature categories were created using custom thresholds for this analysis.
- Weather category 4 had no observations in the dataset.
- Monthly averages combine observations from the same calendar month across both years.
- Weekday averages combine observations across both years.
- The analysis identifies associations and patterns; it does not establish causation or explain the underlying reasons for changes in demand.

## Dataset Source

UCI Machine Learning Repository:

[https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset)

---

**Project Type:** SQL Exploratory Data Analysis (EDA)  
**Database:** MySQL  
**Dataset:** UCI Bike Sharing Dataset
