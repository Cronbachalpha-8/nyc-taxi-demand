CREATE TABLE trips_clean AS
SELECT *,
  EXTRACT(HOUR FROM tpep_pickup_datetime)::INT AS hour,
  EXTRACT(ISODOW FROM tpep_pickup_datetime)::INT AS day_num,  -- 1=Senin ... 7=Minggu
  tpep_pickup_datetime::DATE AS date,
  EXTRACT(EPOCH FROM (tpep_dropoff_datetime - tpep_pickup_datetime)) / 60 AS minute_duration
FROM trips
WHERE tpep_pickup_datetime >= '2026-09-01'
  AND tpep_pickup_datetime <  '2026-10-01'
  AND tpep_dropoff_datetime > tpep_pickup_datetime
  AND fare_amount > 0
  AND trip_distance > 0 AND trip_distance < 100
  AND EXTRACT(EPOCH FROM (tpep_dropoff_datetime - tpep_pickup_datetime)) / 60 < 180;

  select *
  from trips_clean;
