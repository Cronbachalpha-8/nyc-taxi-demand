CREATE TABLE trips (
  tpep_pickup_datetime TIMESTAMP,
  tpep_dropoff_datetime TIMESTAMP,
  passenger_count NUMERIC,
  trip_distance NUMERIC,
  pulocationid INT,
  dolocationid INT,
  fare_amount NUMERIC,
  total_amount NUMERIC
);

CREATE TABLE zones (
  locationid INT,
  borough TEXT,
  zone TEXT,
  service_zone TEXT
);