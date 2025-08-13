-- from the terminal run:
-- psql < air_traffic.sql

DROP DATABASE IF EXISTS air_traffic;

CREATE DATABASE air_traffic;

\c air_traffic

CREATE TABLE passengers (
  id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name  TEXT NOT NULL
);

CREATE TABLE airline (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE airport (
  id SERIAL PRIMARY KEY,
  city TEXT NOT NULL,
  country TEXT NOT NULL
);

CREATE TABLE flights (
  id SERIAL PRIMARY KEY,
  airline_id INT NOT NULL REFERENCES airline(id),
  dep_airport_id INT NOT NULL REFERENCES airport(id),
  arr_airport_id INT NOT NULL REFERENCES airport(id),
  dep_time TIMESTAMPTZ NOT NULL,
  arr_time TIMESTAMPTZ NOT NULL,
  CHECK (dep_airport_id <> arr_airport_id)
);

CREATE TABLE tickets (
  id SERIAL PRIMARY KEY,
  flight_id INT NOT NULL REFERENCES flights(id) ON DELETE CASCADE,
  passenger_id INT NOT NULL REFERENCES passengers(id) ON DELETE CASCADE,
  seat TEXT NOT NULL,
  UNIQUE (flight_id, passenger_id),
  UNIQUE (flight_id, seat)
);

ALTER TABLE passengers ADD CONSTRAINT passengers_name_uniq UNIQUE (first_name, last_name);
ALTER TABLE airport    ADD CONSTRAINT airport_city_country_uniq UNIQUE (city, country);
ALTER TABLE flights    ADD CONSTRAINT flights_nat_uniq
  UNIQUE (airline_id, dep_airport_id, arr_airport_id, dep_time, arr_time);

INSERT INTO passengers (first_name, last_name)
SELECT DISTINCT v.first_name, v.last_name
FROM (
  VALUES 
    ('Jennifer','Finch'),
    ('Thadeus','Gathercoal'),
    ('Sonja','Pauley'),
    ('Waneta','Skeleton'),
    ('Berkie','Wycliff'),
    ('Alvin','Leathes'),
    ('Cory','Squibbes')
 ) AS v(first_name, last_name)
ON CONFLICT (first_name, last_name) DO NOTHING;

INSERT INTO airline (name)
  VALUES
    ('United'),
    ('British Airways'),
    ('Delta'),
    ('TUI Fly Belgium'),
    ('Air China'),
    ('American Airlines'),
    ('Avianca Brasil')
ON CONFLICT (name) DO NOTHING;

INSERT INTO airport (city, country)
SELECT DISTINCT v.city, v.country
FROM (
  VALUES
    ('Washington DC', 'United States'),
    ('Seattle', 'United States'),
    ('Tokyo', 'Japan'),
    ('Los Angeles', 'United States'),
    ('Las Vegas', 'United States'),
    ('Mexico City', 'Mexico'),
    ('Paris', 'France'),
    ('Casablanca', 'Morocco'),
    ('Dubai', 'UAE'),
    ('New York', 'United States'),
    ('Charlotte', 'United States'),
    ('Cedar Rapids', 'United States'),
    ('Chicago', 'United States'),
    ('New Orleans', 'United States'),
    ('Sao Paolo', 'Brazil'),
    ('Santiago', 'Chile'),
    ('London', 'United Kingdom'),
    ('Beijing', 'China')
) AS v(city, country)
ON CONFLICT (city, country) DO NOTHING;

WITH v(airline, from_city, from_country, to_city, to_country, departure, arrival) AS (
  VALUES
    ('United','Washington DC','United States','Seattle','United States','2018-04-08 09:00:00','2018-04-08 12:00:00'),
    ('British Airways','Tokyo','Japan','London','United Kingdom','2018-12-19 12:45:00','2018-12-19 16:15:00'),
    ('Delta','Los Angeles','United States','Las Vegas','United States','2018-01-02 07:00:00','2018-01-02 08:03:00'),
    ('Delta','Seattle','United States','Mexico City','Mexico','2018-04-15 16:50:00','2018-04-15 21:00:00'),
    ('TUI Fly Belgium','Paris','France','Casablanca','Morocco','2018-08-01 18:30:00','2018-08-01 21:50:00'),
    ('Air China','Dubai','UAE','Beijing','China','2018-10-31 01:15:00','2018-10-31 12:55:00'),
    ('United','New York','United States','Charlotte','United States','2019-02-06 06:00:00','2019-02-06 07:47:00'),
    ('American Airlines','Cedar Rapids','United States','Chicago','United States','2018-12-22 14:42:00','2018-12-22 15:56:00'),
    ('American Airlines','Charlotte','United States','New Orleans','United States','2019-02-06 16:28:00','2019-02-06 19:18:00'),
    ('Avianca Brasil','Sao Paolo','Brazil','Santiago','Chile','2019-01-20 19:30:00','2019-01-20 22:45:00')
)
INSERT INTO flights (airline_id, dep_airport_id, arr_airport_id, dep_time, arr_time)
SELECT DISTINCT a.id, ap_from.id, ap_to.id,
       v.departure::timestamptz, v.arrival::timestamptz
FROM v
JOIN airline a       ON a.name = v.airline
JOIN airport ap_from ON ap_from.city = v.from_city AND ap_from.country = v.from_country
JOIN airport ap_to   ON ap_to.city   = v.to_city   AND ap_to.country   = v.to_country
ON CONFLICT (airline_id, dep_airport_id, arr_airport_id, dep_time, arr_time) DO NOTHING;

WITH v(first_name, last_name, seat, departure, arrival, airline,
       from_city, from_country, to_city, to_country) AS (
  VALUES
    ('Jennifer','Finch','33B','2018-04-08 09:00:00','2018-04-08 12:00:00','United','Washington DC','United States','Seattle','United States'),
    ('Thadeus','Gathercoal','8A','2018-12-19 12:45:00','2018-12-19 16:15:00','British Airways','Tokyo','Japan','London','United Kingdom'),
    ('Sonja','Pauley','12F','2018-01-02 07:00:00','2018-01-02 08:03:00','Delta','Los Angeles','United States','Las Vegas','United States'),
    ('Jennifer','Finch','20A','2018-04-15 16:50:00','2018-04-15 21:00:00','Delta','Seattle','United States','Mexico City','Mexico'),
    ('Waneta','Skeleton','23D','2018-08-01 18:30:00','2018-08-01 21:50:00','TUI Fly Belgium','Paris','France','Casablanca','Morocco'),
    ('Thadeus','Gathercoal','18C','2018-10-31 01:15:00','2018-10-31 12:55:00','Air China','Dubai','UAE','Beijing','China'),
    ('Berkie','Wycliff','9E','2019-02-06 06:00:00','2019-02-06 07:47:00','United','New York','United States','Charlotte','United States'),
    ('Alvin','Leathes','1A','2018-12-22 14:42:00','2018-12-22 15:56:00','American Airlines','Cedar Rapids','United States','Chicago','United States'),
    ('Berkie','Wycliff','32B','2019-02-06 16:28:00','2019-02-06 19:18:00','American Airlines','Charlotte','United States','New Orleans','United States'),
    ('Cory','Squibbes','10D','2019-01-20 19:30:00','2019-01-20 22:45:00','Avianca Brasil','Sao Paolo','Brazil','Santiago','Chile')
)
INSERT INTO tickets (flight_id, passenger_id, seat)
SELECT f.id, p.id, v.seat
FROM v
JOIN passengers p    ON p.first_name = v.first_name AND p.last_name = v.last_name
JOIN airline a       ON a.name = v.airline
JOIN airport ap_from ON ap_from.city = v.from_city AND ap_from.country = v.from_country
JOIN airport ap_to   ON ap_to.city   = v.to_city   AND ap_to.country   = v.to_country
JOIN flights f ON f.airline_id = a.id
              AND f.dep_airport_id = ap_from.id
              AND f.arr_airport_id = ap_to.id
              AND f.dep_time = v.departure::timestamptz
              AND f.arr_time = v.arrival::timestamptz
ON CONFLICT (flight_id, passenger_id) DO NOTHING;