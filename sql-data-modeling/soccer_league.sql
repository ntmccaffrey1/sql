DROP DATABASE IF EXISTS soccer_league;

CREATE DATABASE soccer_league;

\c soccer_league

-- Referees
CREATE TABLE referees (
    id SERIAL PRIMARY KEY,
    ref_name VARCHAR(150) NOT NULL
);

-- Teams
CREATE TABLE teams (
    id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    team_location VARCHAR(100)
);

-- Season
CREATE TABLE season (
    id SERIAL PRIMARY KEY,
    season_start_date DATE NOT NULL,
    season_end_date DATE NOT NULL
);

-- Players
CREATE TABLE players (
    id SERIAL PRIMARY KEY,
    player_name VARCHAR(100) NOT NULL,
    team_id INT NOT NULL REFERENCES teams(id) ON DELETE RESTRICT
);

-- Matches
CREATE TABLE matches (
    id SERIAL PRIMARY KEY,
    home_team_id INT NOT NULL REFERENCES teams(id) ON DELETE RESTRICT,
    away_team_id INT NOT NULL REFERENCES teams(id) ON DELETE RESTRICT,
    match_date DATE NOT NULL,
    match_location VARCHAR(100) NOT NULL,
    referee_id INT NOT NULL REFERENCES referees(id) ON DELETE RESTRICT,
    season_id INT NOT NULL REFERENCES season(id) ON DELETE RESTRICT
);

-- Results
CREATE TABLE results (
    id SERIAL PRIMARY KEY,
    team_id INT NOT NULL REFERENCES teams(id) ON DELETE RESTRICT,
    match_id INT NOT NULL REFERENCES matches(id) ON DELETE CASCADE,
    result VARCHAR(100) NOT NULL
);

-- Goals
CREATE TABLE goals (
    id SERIAL PRIMARY KEY,
    player_id INT NOT NULL REFERENCES players(id) ON DELETE RESTRICT,
    match_id INT NOT NULL REFERENCES matches(id) ON DELETE CASCADE
);

-- Referees
INSERT INTO referees (id, ref_name) VALUES
  (1, 'Riley Morgan'),
  (2, 'Casey Adams'),
  (3, 'Taylor Nguyen');

-- Teams
INSERT INTO teams (id, team_name, team_location) VALUES
  (1, 'Thunder FC',     'Seattle, WA'),
  (2, 'Capital United', 'Washington, DC'),
  (3, 'Bay City SC',    'San Francisco, CA'),
  (4, 'Lakeside Rovers','Chicago, IL');

-- Season
INSERT INTO season (id, season_start_date, season_end_date) VALUES
  (1, '2025-08-01', '2026-05-31');

-- Players
INSERT INTO players (id, player_name, team_id) VALUES
  (1,  'Alex Rivera',     1),
  (2,  'Marco Chen',      1),
  (3,  'Sam Malik',       1),
  (4,  'Jordan Kim',      2),
  (5,  'Leo Carter',      2),
  (6,  'Priya Shah',      2),
  (7,  'Diego Alvarez',   3),
  (8,  'Ethan Brooks',    3),
  (9,  'Kai Nakamura',    3),
  (10, 'Noah Patel',      4),
  (11, 'Oliver Jensen',   4),
  (12, 'Mia Rossi',       4);

-- Matches (all in season 1)
INSERT INTO matches (id, home_team_id, away_team_id, match_date, match_location, referee_id, season_id) VALUES
  (1, 1, 2, '2025-09-05', 'Lumen Field',      1, 1),
  (2, 3, 4, '2025-09-12', 'Bay City Stadium', 2, 1),
  (3, 2, 3, '2025-09-19', 'Capital Arena',    3, 1),
  (4, 4, 1, '2025-10-03', 'Lakefront Park',   1, 1);

-- Results (two rows per match: one per team)
INSERT INTO results (id, team_id, match_id, result) VALUES
  (1, 1, 1, 'win'),   (2, 2, 1, 'loss'),
  (3, 3, 2, 'draw'),  (4, 4, 2, 'draw'),
  (5, 2, 3, 'loss'),  (6, 3, 3, 'win'),
  (7, 4, 4, 'draw'),  (8, 1, 4, 'draw');

-- Goals (align with results above)
-- Match 1: Thunder 2–1 Capital
INSERT INTO goals (id, player_id, match_id) VALUES
  (1, 1, 1), 
  (2, 2, 1), 
  (3, 4, 1); 

-- Match 2: 0–0 (no goals)

-- Match 3: 
INSERT INTO goals (id, player_id, match_id) VALUES
  (4, 5, 3), 
  (5, 7, 3), 
  (6, 7, 3), 
  (7, 8, 3); 

-- Match 4:
INSERT INTO goals (id, player_id, match_id) VALUES
  (8, 12, 4),
  (9, 10, 4),
  (10, 3, 4),
  (11, 1, 4);