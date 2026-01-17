-- =====================================================
-- BookMyShow Database Schema
-- Following 1NF, 2NF, 3NF, and BCNF Normalization Rules
-- =====================================================

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS shows;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS theatres;
DROP TABLE IF EXISTS languages;
DROP TABLE IF EXISTS formats;
DROP TABLE IF EXISTS ratings;
DROP TABLE IF EXISTS cinema_technologies;

-- =====================================================
-- REFERENCE TABLES (Lookup Tables)
-- =====================================================

-- Languages Table
CREATE TABLE languages (
    language_id INT PRIMARY KEY AUTO_INCREMENT,
    language_name VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Formats Table (2D, 3D, etc.)
CREATE TABLE formats (
    format_id INT PRIMARY KEY AUTO_INCREMENT,
    format_name VARCHAR(10) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Ratings Table (UA, U, A, etc.)
CREATE TABLE ratings (
    rating_id INT PRIMARY KEY AUTO_INCREMENT,
    rating_code VARCHAR(10) NOT NULL UNIQUE,
    rating_description VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Cinema Technologies Table
CREATE TABLE cinema_technologies (
    technology_id INT PRIMARY KEY AUTO_INCREMENT,
    technology_name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- CORE ENTITY TABLES
-- =====================================================

-- Theatres Table
CREATE TABLE theatres (
    theatre_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_name VARCHAR(200) NOT NULL,
    location VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_theatre_name (theatre_name),
    INDEX idx_city (city)
);

-- Movies Table
CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_name VARCHAR(200) NOT NULL,
    language_id INT NOT NULL,
    format_id INT NOT NULL,
    rating_id INT NOT NULL,
    release_date DATE,
    duration_minutes INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (language_id) REFERENCES languages(language_id) ON DELETE RESTRICT,
    FOREIGN KEY (format_id) REFERENCES formats(format_id) ON DELETE RESTRICT,
    FOREIGN KEY (rating_id) REFERENCES ratings(rating_id) ON DELETE RESTRICT,
    INDEX idx_movie_name (movie_name)
);

-- Shows Table (Main junction table)
CREATE TABLE shows (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_id INT NOT NULL,
    movie_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    technology_id INT NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (theatre_id) REFERENCES theatres(theatre_id) ON DELETE CASCADE,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (technology_id) REFERENCES cinema_technologies(technology_id) ON DELETE RESTRICT,
    INDEX idx_show_date (show_date),
    INDEX idx_theatre_date (theatre_id, show_date),
    INDEX idx_show_datetime (show_date, show_time),
    UNIQUE KEY unique_show (theatre_id, movie_id, show_date, show_time)
);

-- =====================================================
-- SAMPLE DATA INSERTION
-- =====================================================

-- Insert Languages
INSERT INTO languages (language_name) VALUES
('Telugu'),
('Hindi'),
('English'),
('Tamil'),
('Kannada'),
('Malayalam');

-- Insert Formats
INSERT INTO formats (format_name) VALUES
('2D'),
('3D'),
('4DX'),
('IMAX');

-- Insert Ratings
INSERT INTO ratings (rating_code, rating_description) VALUES
('U', 'Unrestricted Public Exhibition'),
('UA', 'Parental Guidance for children below 12 years'),
('A', 'Restricted to adults'),
('S', 'Restricted to special class');

-- Insert Cinema Technologies
INSERT INTO cinema_technologies (technology_name) VALUES
('4K Dolby 7.1'),
('4K AT4DGo'),
('Dolby 7.1'),
('Playhouse 4K'),
('Dolby Atmos'),
('IMAX 3D');

-- Insert Theatres
INSERT INTO theatres (theatre_name, location, city, state) VALUES
('PVR: Nexus (Forum Mall)', 'Forum Mall, Koramangala', 'Bangalore', 'Karnataka'),
('PVR: Orion Mall', 'Orion Mall, Malleswaram', 'Bangalore', 'Karnataka'),
('INOX: Garuda Mall', 'Garuda Mall, Magrath Road', 'Bangalore', 'Karnataka'),
('Cinepolis: Phoenix Mall', 'Phoenix Mall, Whitefield', 'Bangalore', 'Karnataka');

-- Insert Movies
INSERT INTO movies (movie_name, language_id, format_id, rating_id, release_date, duration_minutes) VALUES
('Dasara', 1, 1, 2, '2023-03-30', 145),
('Kisi Ka Bhai Kisi Ki Jaan', 2, 1, 2, '2023-04-21', 165),
('Tu Jhoothi Main Makkaar', 2, 1, 2, '2023-03-08', 160),
('Avatar: The Way of Water', 3, 2, 2, '2022-12-16', 192),
('Pathaan', 2, 1, 2, '2023-01-25', 146),
('Varisu', 4, 1, 2, '2023-01-11', 170);

-- Insert Shows for PVR: Nexus (theatre_id = 1)
-- For April 25, 2024 (TUE 25 APR)
INSERT INTO shows (theatre_id, movie_id, show_date, show_time, technology_id, is_available) VALUES
(1, 1, '2024-04-25', '12:15:00', 1, TRUE),  -- Dasara
(1, 2, '2024-04-25', '13:00:00', 2, FALSE), -- Kisi Ka Bhai (unavailable - gray)
(1, 2, '2024-04-25', '16:10:00', 2, TRUE),  -- Kisi Ka Bhai
(1, 2, '2024-04-25', '18:20:00', 1, TRUE),  -- Kisi Ka Bhai
(1, 2, '2024-04-25', '19:20:00', 2, TRUE),  -- Kisi Ka Bhai
(1, 2, '2024-04-25', '22:30:00', 2, TRUE),  -- Kisi Ka Bhai
(1, 3, '2024-04-25', '13:15:00', 3, TRUE),  -- Tu Jhoothi Main Makkaar
(1, 4, '2024-04-25', '13:20:00', 4, TRUE); -- Avatar

-- Insert Shows for April 26, 2024 (WED 26 APR)
INSERT INTO shows (theatre_id, movie_id, show_date, show_time, technology_id, is_available) VALUES
(1, 1, '2024-04-26', '10:00:00', 1, TRUE),
(1, 2, '2024-04-26', '14:00:00', 2, TRUE),
(1, 2, '2024-04-26', '17:00:00', 1, TRUE),
(1, 3, '2024-04-26', '15:30:00', 3, TRUE),
(1, 4, '2024-04-26', '19:00:00', 4, TRUE);

-- Insert Shows for May 19, 2024 (FRI 19 MAY)
INSERT INTO shows (theatre_id, movie_id, show_date, show_time, technology_id, is_available) VALUES
(1, 1, '2024-05-19', '11:00:00', 1, TRUE),
(1, 2, '2024-05-19', '14:30:00', 2, TRUE),
(1, 2, '2024-05-19', '18:00:00', 1, TRUE),
(1, 3, '2024-05-19', '16:00:00', 3, TRUE),
(1, 4, '2024-05-19', '20:00:00', 4, TRUE);

-- Insert Shows for other theatres (sample)
INSERT INTO shows (theatre_id, movie_id, show_date, show_time, technology_id, is_available) VALUES
(2, 1, '2024-04-25', '12:00:00', 1, TRUE),
(2, 2, '2024-04-25', '15:00:00', 2, TRUE),
(2, 3, '2024-04-25', '18:00:00', 3, TRUE),
(3, 1, '2024-04-25', '13:00:00', 1, TRUE),
(3, 4, '2024-04-25', '16:00:00', 4, TRUE);

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Check all tables
SELECT 'Theatres' AS table_name, COUNT(*) AS row_count FROM theatres
UNION ALL
SELECT 'Movies', COUNT(*) FROM movies
UNION ALL
SELECT 'Shows', COUNT(*) FROM shows
UNION ALL
SELECT 'Languages', COUNT(*) FROM languages
UNION ALL
SELECT 'Formats', COUNT(*) FROM formats
UNION ALL
SELECT 'Ratings', COUNT(*) FROM ratings
UNION ALL
SELECT 'Cinema Technologies', COUNT(*) FROM cinema_technologies;
