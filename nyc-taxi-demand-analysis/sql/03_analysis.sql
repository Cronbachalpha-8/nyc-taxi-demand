-- 1. Permintaan per Jam
SELECT 
	hour,
	COUNT(*) AS total_trips,
	ROUND(AVG(fare_amount), 2) AS avg_fare
FROM trips_clean
GROUP BY 1 ORDER BY 1;

-- 2. Pola Hari x Jam (heatmap)
SELECT
  CASE day_num 
  	WHEN 1 THEN 'Monday' 
	WHEN 2 THEN 'Tuesday'
	WHEN 3 THEN 'Wednesday'
    WHEN 4 THEN 'Thursday'
	WHEN 5 THEN 'Friday'
	WHEN 6 THEN 'Saturday' 
	ELSE 'Sunday' 
	END AS day,
  day_num,
  hour,
  COUNT(*) AS total_trips
FROM trips_clean
GROUP BY day_num, hour
ORDER BY day_num, hour;



-- 3. 20 zona penjemputan teratas
SELECT 
	z.borough,
	z.zone,
	COUNT(*) AS total_trips
FROM trips_clean t
JOIN zones z ON t.pulocationid = z.locationid
GROUP BY z.borough, z.zone
ORDER BY total_trips DESC LIMIT 20;

-- 3b. Data zona lengkap
select
	z.locationid,
	z.borough,
	z.zone,
	count(*) as total_trips
from trips_clean tc
join zones z on tc.pulocationid = z.locationid
group by 1,2,3
order by total_trips desc;

select count(*)
from trips_clean;

-- 4. Periode sibuk (hari kerja vs akhir pekan)
SELECT
  CASE WHEN day_num >= 6 THEN 'Weekend' ELSE 'Weekday' END AS day_type,
  CASE
  	WHEN hour BETWEEN 7 AND 9 THEN 'Busy morning'
    WHEN hour BETWEEN 17 AND 21 THEN 'Busy evening'
    WHEN hour >= 22 OR hour <= 4 THEN 'Night'
    ELSE 'Normal'
	END AS period,
  COUNT(*) AS total_trips,
  ROUND(AVG(fare_amount), 2) AS avg_fare,
  ROUND(AVG(minute_duration)::NUMERIC, 1) AS avg_duration,
  ROUND((SUM(fare_amount) / SUM(minute_duration))::NUMERIC, 2) AS fare_per_min
FROM trips_clean
GROUP BY day_type, period;


-- 5. Tren harian (untuk melihat efek hari labor day 7 sept)
SELECT
	date,
	COUNT(*) AS total_trips
FROM trips_clean
GROUP BY date ORDER BY date;

