DROP DATABASE IF EXISTS craigslist;

CREATE DATABASE craigslist;

\c craigslist

-- Regions
CREATE TABLE regions (
    id SERIAL PRIMARY KEY,
    region_name VARCHAR(200) NOT NULL
);

-- Categories
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    cat_name VARCHAR(100) NOT NULL
);

-- User
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    username VARCHAR(100) NOT NULL,
    en_password VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    pref_region_id INT REFERENCES regions(id) ON DELETE SET NULL
);

-- Posts
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    post_text TEXT NOT NULL,
    post_location VARCHAR(150) NOT NULL,
    user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    region_id INT NOT NULL REFERENCES regions(id) ON DELETE RESTRICT,
    category_id INT NOT NULL REFERENCES categories(id) ON DELETE RESTRICT
);

-- Regions
INSERT INTO regions (id, region_name) VALUES
  (1, 'Providence, RI'),
  (2, 'Boston, MA'),
  (3, 'New York, NY'),
  (4, 'Chicago, IL');

-- Categories
INSERT INTO categories (id, cat_name) VALUES
  (1, 'For Sale'),
  (2, 'Housing'),
  (3, 'Services'),
  (4, 'Jobs'),
  (5, 'Gigs'),
  (6, 'Community');

-- Users
INSERT INTO users (id, first_name, last_name, username, en_password, email, pref_region_id) VALUES
  (1, 'Nolan',  'McCaffrey', 'nolanmc',   'hash_w1u9a7', 'nolan@example.com', 1),
  (2, 'Alex',   'Miller',    'alexm',     'hash_q3p2d4', 'alex@example.com',  2),
  (3, 'Jane',   'Smith',     'janes',     'hash_k9z8x2', 'jane@example.com',  3),
  (4, 'Bob',    'Hope',      'bobhope',   'hash_r7s5t1', 'bob@example.com',   1),
  (5, 'Melody', 'Jones',     'melj',      'hash_m4n6b8', 'melody@example.com',2),
  (6, 'Sarah',  'Palmer',    'sarahp',    'hash_f5h2c1', 'sarah@example.com', 4);

-- Posts
INSERT INTO posts (id, title, post_text, post_location, user_id, region_id, category_id) VALUES
  (1, 'Mid-Century Desk', 'Solid wood, great condition. Pickup only.', 'Federal Hill',      1, 1, 1),
  (2, '1BR Apartment',    'Sunny 1BR near T station. No brokers.',     'Somerville',        2, 2, 2),
  (3, 'Web Dev Services', 'React/Node freelance, portfolio on request','Remote',            3, 3, 3),
  (4, 'Barista (FT)',     'Coffee shop hiring experienced barista.',    'Downtown',          4, 1, 4),
  (5, 'Yard Work Gig',    'Weekend leaf cleanup, bring your tools.',    'Cranston',          1, 1, 5),
  (6, 'Guitar Lessons',   'Beginner to advanced, in-person or online.', 'Brookline',         2, 2, 6),
  (7, 'Sofa - Like New',  'Lightly used sectional, no pets/smoke.',     'Astoria',           3, 3, 1),
  (8, 'Room for Rent',    'Large room in 3BR, utilities included.',     'Logan Square',      6, 4, 2),
  (9, 'Help Wanted: QA',  'Entry-level QA tester, training provided.',  'Remote (EST hours)',5, 2, 4),
  (10,'Logo Design Gig',  'Flat-fee logo package, 3 concepts.',         'Remote',            3, 3, 5);