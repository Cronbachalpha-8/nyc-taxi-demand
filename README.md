# NYC Taxi Demand Patterns: When and Where Does Demand Peak?

Analysis of 3.67M NYC yellow taxi trips (September 2026) to understand
demand patterns and their implications for driver incentives.

**Dashboard:** [Tableau Public](https://public.tableau.com/app/profile/alfa.febrian/viz/Book2_17964174228150/Dashboard2)
**Research brief:** [PDF](https://github.com/Cronbachalpha-8/nyc-taxi-demand/blob/6651c25e91bf09caac1abb24e4f539ef58da324a/nyc-taxi-demand-analysis/brief/NYC%20Taxi%20Demand%20Patterns.pdf)

## Research question
When and where does demand peak, and what does it mean for driver incentive planning?

## Key findings
- Evening hours (17:00-22:59) carry 37% of trips, peaking at 20:00.
- The top 20 pickup zones account for 57% of trips; 18 are in Manhattan.
- Fare per minute is $1.19 in the weekday evening rush vs $1.44 overnight.
- Labor Day volume was about 17% below other Mondays.

## Recommendations
1.	Test time-based incentives on weekday evenings (about 17:00 to 22:00).
2.	Focus zone-level supply planning on the Upper East Side, Midtown and the two airports.
3.	Treat weekend nights as a separate planning window.
4.	Build calendar events into demand forecasts. 


## Tools
PostgreSQL (cleaning and analysis), Tableau Public (dashboard and map)

## Data
NYC TLC Yellow Taxi Trip Records, September 2026, plus the taxi zone
lookup and shapefile: https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page
Raw data is not included because of file size.

## How to reproduce
1. Download the data above and convert Parquet to CSV.
2. Run `sql/01_create_tables.sql`, then `02_cleaning.sql`, then `03_analysis_queries.sql`.
3. Export query results and open them in Tableau.

## Limitations
Yellow taxi data, not ride-hailling data; one month only; no driver supply data;
fare per minute excludes waiting time; descriptive analysis only.
