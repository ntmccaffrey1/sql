-- from the terminal run:
-- psql < music.sql

DROP DATABASE IF EXISTS music;

CREATE DATABASE music;

\c music

CREATE TABLE albums (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE artists (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE producers (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE songs (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  duration_in_seconds INTEGER NOT NULL,
  release_date DATE NOT NULL,
  album_id INT NOT NULL REFERENCES albums(id) ON DELETE RESTRICT
);

CREATE TABLE song_artists (
  song_id INT NOT NULL REFERENCES songs(id) ON DELETE CASCADE,
  artist_id INT NOT NULL REFERENCES artists(id) ON DELETE CASCADE,
  PRIMARY KEY (song_id, artist_id)
);

CREATE TABLE song_producers (
  song_id INT NOT NULL REFERENCES songs(id) ON DELETE CASCADE,
  producer_id INT NOT NULL REFERENCES producers(id) ON DELETE CASCADE,
  PRIMARY KEY (song_id, producer_id)
);

INSERT INTO albums (name) VALUES
  ('Middle of Nowhere'),
  ('A Night at the Opera'),
  ('Daydream'),
  ('A Star Is Born'),
  ('Silver Side Up'),
  ('The Blueprint 3'),
  ('Prism'),
  ('Hands All Over'),
  ('Let Go'),
  ('The Writing''s on the Wall');

INSERT INTO artists (name) VALUES
  ('Hanson'),
  ('Queen'),
  ('Mariah Cary'),
  ('Boyz II Men'),
  ('Lady Gaga'),
  ('Bradley Cooper'),
  ('Nickelback'),
  ('Jay Z'),
  ('Alicia Keys'),
  ('Katy Perry'),
  ('Juicy J'),
  ('Maroon 5'),
  ('Christina Aguilera'),
  ('Avril Lavigne'),
  ('Destiny''s Child')
ON CONFLICT (name) DO NOTHING;

INSERT INTO producers (name) VALUES
  ('Dust Brothers'),
  ('Stephen Lironi'),
  ('Roy Thomas Baker'),
  ('Walter Afanasieff'),
  ('Benjamin Rice'),
  ('Rick Parashar'),
  ('Al Shux'),
  ('Max Martin'),
  ('Cirkut'),
  ('Shellback'),
  ('Benny Blanco'),
  ('The Matrix'),
  ('Darkchild')
ON CONFLICT (name) DO NOTHING;

INSERT INTO songs (title, duration_in_seconds, release_date, album_id)
VALUES 
  ('MMMBop', 238, '1997-04-15', (SELECT id FROM albums WHERE name = 'Middle of Nowhere')),
  ('Bohemian Rhapsody', 355, '1975-10-31', (SELECT id FROM albums WHERE name = 'A Night at the Opera')),
  ('One Sweet Day', 282, '1995-11-14', (SELECT id FROM albums WHERE name = 'Daydream')),
  ('Shallow', 216, '2018-09-27', (SELECT id FROM albums WHERE name = 'A Star Is Born')),
  ('How You Remind Me', 223, '2001-08-21', (SELECT id FROM albums WHERE name = 'Silver Side Up')),
  ('New York State of Mind', 276, '2009-10-20', (SELECT id FROM albums WHERE name = 'The Blueprint 3')),
  ('Dark Horse', 215, '2013-12-17', (SELECT id FROM albums WHERE name = 'Prism')),
  ('Moves Like Jagger', 201, '2011-06-21', (SELECT id FROM albums WHERE name = 'Hands All Over')),
  ('Complicated', 244, '2002-05-14', (SELECT id FROM albums WHERE name = 'Let Go')),
  ('Say My Name', 240, '1999-11-07', (SELECT id FROM albums WHERE name = 'The Writing''s on the Wall'));

INSERT INTO song_artists (song_id, artist_id)
SELECT s.id, a.id
FROM songs s
JOIN artists a ON (
  (s.title = 'MMMBop' AND a.name = 'Hanson') OR
  (s.title = 'Bohemian Rhapsody' AND a.name = 'Queen') OR
  (s.title = 'One Sweet Day' AND a.name IN ('Mariah Carey', 'Bradley Cooper')) OR
  (s.title = 'Shallow' AND a.name IN ('Lady Gaga', 'Bradley Cooper')) OR
  (s.title = 'How You Remind Me' AND a.name = 'Nickelback') OR
  (s.title = 'New York State of Mind' AND a.name IN ('Jay Z', 'Alicia Keys')) OR
  (s.title = 'Dark Horse' AND a.name IN ('Katy Perry', 'Juicy J')) OR
  (s.title = 'Moves Like Jagger' AND a.name IN ('Maroon 5', 'Christina Aguilera')) OR
  (s.title = 'Complicated' AND a.name = 'Avril Lavigne') OR
  (s.title = 'Say My Name' AND a.name = 'Destiny''s Child')
);

INSERT INTO song_producers (song_id, producer_id)
SELECT s.id, p.id
FROM songs s
JOIN producers p ON (
  (s.title = 'MMMBop' AND p.name IN ('Dust Brothers', 'Stephen Lironi')) OR
  (s.title = 'Bohemian Rhapsody' AND p.name = 'Roy Thomas Baker') OR
  (s.title = 'One Sweet Day' AND p.name = 'Walter Afanasieff') OR
  (s.title = 'Shallow' AND p.name = 'Benjamin Rice') OR
  (s.title = 'How You Remind Me' AND p.name = 'Rick Parashar') OR
  (s.title = 'New York State of Mind' AND p.name = 'Al Shux') OR
  (s.title = 'Dark Horse' AND p.name IN ('Max Martin', 'Cirkut')) OR
  (s.title = 'Moves Like Jagger' AND p.name IN ('Shellback', 'Benny Blanco')) OR
  (s.title = 'Complicated' AND p.name = 'The Matrix') OR
  (s.title = 'Say My Name' AND p.name = 'Darkchild')
);
