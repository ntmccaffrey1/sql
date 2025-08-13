-- from the terminal run:
-- psql < outer_space.sql

DROP DATABASE IF EXISTS outer_space;

CREATE DATABASE outer_space;

\c outer_space

CREATE TABLE galaxies (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE orbits_around (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  galaxy_id INT NOT NULL REFERENCES galaxies(id) 
);

CREATE TABLE planets (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  orbital_period_in_years DOUBLE PRECISION NOT NULL,
  orbits_around_id INT NOT NULL REFERENCES orbits_around(id)
);

CREATE TABLE moons (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  planet_id INT NOT NULL REFERENCES planets(id),
  UNIQUE (planet_id, name)
);

INSERT INTO galaxies (name) VALUES ('Milky Way');

INSERT INTO orbits_around (name, galaxy_id)
SELECT v.star_name, g.id
FROM (
  VALUES
    ('The Sun',            'Milky Way'),
    ('Proxima Centauri',   'Milky Way'),
    ('Gliese 876',         'Milky Way')
) AS v(star_name, galaxy_name)
JOIN galaxies g ON g.name = v.galaxy_name
ON CONFLICT (name) DO NOTHING;

INSERT INTO planets (name, orbital_period_in_years, orbits_around_id)
SELECT v.planet, v.period, s.id
FROM (
  VALUES
    ('Earth',               1.00,  'The Sun'),
    ('Mars',                1.88,  'The Sun'),
    ('Venus',               0.62,  'The Sun'),
    ('Neptune',           164.80,  'The Sun'),
    ('Proxima Centauri b',  0.03,  'Proxima Centauri'),
    ('Gliese 876 b',        0.23,  'Gliese 876')
) AS v(planet, period, star_name)
JOIN orbits_around s ON s.name = v.star_name
ON CONFLICT (name) DO NOTHING;

INSERT INTO moons (name, planet_id)
SELECT v.moon, p.id
FROM (
  VALUES
    ('The Moon', 'Earth'),
    ('Phobos', 'Mars'),
    ('Deimos', 'Mars'),
    ('Naiad', 'Neptune'),
    ('Thalassa', 'Neptune'),
    ('Despina', 'Neptune'),
    ('Galatea', 'Neptune'),
    ('Larissa', 'Neptune'),
    ('S/2004 N 1', 'Neptune'),
    ('Proteus', 'Neptune'),
    ('Triton', 'Neptune'),
    ('Nereid', 'Neptune'),
    ('Halimede', 'Neptune'),
    ('Sao', 'Neptune'),
    ('Laomedeia', 'Neptune'),
    ('Psamathe', 'Neptune'),
    ('Neso', 'Neptune')
) AS v(moon, planet_name)
JOIN planets p ON p.name = v.planet_name
ON CONFLICT (planet_id, name) DO NOTHING;