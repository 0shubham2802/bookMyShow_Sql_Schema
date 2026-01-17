-- =====================================================
-- P2: Query to list all shows on a given date at a given theatre
-- =====================================================

-- Query to get all shows for a specific date and theatre
-- Parameters: 
--   @theatre_id: ID of the theatre (or use theatre name)
--   @show_date: Date for which to fetch shows (format: 'YYYY-MM-DD')

-- Method 1: Using theatre_id and date
SELECT 
    m.movie_name,
    CONCAT(m.movie_name, '(', r.rating_code, ')') AS movie_with_rating,
    l.language_name AS language,
    f.format_name AS format,
    s.show_time,
    ct.technology_name AS cinema_technology,
    s.is_available,
    CASE 
        WHEN s.is_available = TRUE THEN 'Available'
        ELSE 'Unavailable'
    END AS availability_status
FROM 
    shows s
    INNER JOIN movies m ON s.movie_id = m.movie_id
    INNER JOIN theatres t ON s.theatre_id = t.theatre_id
    INNER JOIN languages l ON m.language_id = l.language_id
    INNER JOIN formats f ON m.format_id = f.format_id
    INNER JOIN ratings r ON m.rating_id = r.rating_id
    INNER JOIN cinema_technologies ct ON s.technology_id = ct.technology_id
WHERE 
    t.theatre_id = 1  -- Replace with your theatre_id
    AND s.show_date = '2024-04-25'  -- Replace with your date
ORDER BY 
    m.movie_name ASC,
    s.show_time ASC;

-- =====================================================
-- Method 2: Using theatre name and date (more user-friendly)
-- =====================================================

SELECT 
    m.movie_name,
    CONCAT(m.movie_name, '(', r.rating_code, ')') AS movie_with_rating,
    CONCAT(l.language_name, ', ', f.format_name) AS language_format,
    TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
    s.show_time AS show_time_24h,
    ct.technology_name AS cinema_technology,
    s.is_available,
    CASE 
        WHEN s.is_available = TRUE THEN 'Available'
        ELSE 'Unavailable'
    END AS availability_status
FROM 
    shows s
    INNER JOIN movies m ON s.movie_id = m.movie_id
    INNER JOIN theatres t ON s.theatre_id = t.theatre_id
    INNER JOIN languages l ON m.language_id = l.language_id
    INNER JOIN formats f ON m.format_id = f.format_id
    INNER JOIN ratings r ON m.rating_id = r.rating_id
    INNER JOIN cinema_technologies ct ON s.technology_id = ct.technology_id
WHERE 
    t.theatre_name LIKE '%PVR: Nexus%'  -- Replace with your theatre name
    AND s.show_date = '2024-04-25'  -- Replace with your date
ORDER BY 
    m.movie_name ASC,
    s.show_time ASC;

-- =====================================================
-- Method 3: Using stored procedure (recommended for production)
-- =====================================================

DELIMITER //

CREATE PROCEDURE GetShowsByTheatreAndDate(
    IN p_theatre_name VARCHAR(200),
    IN p_show_date DATE
)
BEGIN
    SELECT 
        m.movie_name,
        CONCAT(m.movie_name, '(', r.rating_code, ')') AS movie_with_rating,
        CONCAT(l.language_name, ', ', f.format_name) AS language_format,
        TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
        ct.technology_name AS cinema_technology,
        s.is_available,
        CASE 
            WHEN s.is_available = TRUE THEN 'Available'
            ELSE 'Unavailable'
        END AS availability_status
    FROM 
        shows s
        INNER JOIN movies m ON s.movie_id = m.movie_id
        INNER JOIN theatres t ON s.theatre_id = t.theatre_id
        INNER JOIN languages l ON m.language_id = l.language_id
        INNER JOIN formats f ON m.format_id = f.format_id
        INNER JOIN ratings r ON m.rating_id = r.rating_id
        INNER JOIN cinema_technologies ct ON s.technology_id = ct.technology_id
    WHERE 
        t.theatre_name LIKE CONCAT('%', p_theatre_name, '%')
        AND s.show_date = p_show_date
    ORDER BY 
        m.movie_name ASC,
        s.show_time ASC;
END //

DELIMITER ;

-- Usage of stored procedure:
-- CALL GetShowsByTheatreAndDate('PVR: Nexus', '2024-04-25');

-- =====================================================
-- Method 4: Get next 7 days of shows for a theatre
-- =====================================================

SELECT 
    s.show_date,
    DATE_FORMAT(s.show_date, '%a %d %b') AS formatted_date,
    m.movie_name,
    CONCAT(m.movie_name, '(', r.rating_code, ')') AS movie_with_rating,
    CONCAT(l.language_name, ', ', f.format_name) AS language_format,
    TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
    ct.technology_name AS cinema_technology,
    s.is_available
FROM 
    shows s
    INNER JOIN movies m ON s.movie_id = m.movie_id
    INNER JOIN theatres t ON s.theatre_id = t.theatre_id
    INNER JOIN languages l ON m.language_id = l.language_id
    INNER JOIN formats f ON m.format_id = f.format_id
    INNER JOIN ratings r ON m.rating_id = r.rating_id
    INNER JOIN cinema_technologies ct ON s.technology_id = ct.technology_id
WHERE 
    t.theatre_id = 1  -- Replace with your theatre_id
    AND s.show_date >= CURDATE()
    AND s.show_date <= DATE_ADD(CURDATE(), INTERVAL 7 DAY)
ORDER BY 
    s.show_date ASC,
    m.movie_name ASC,
    s.show_time ASC;
