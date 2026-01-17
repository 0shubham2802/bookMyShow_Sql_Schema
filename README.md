# BookMyShow Database Project

Hey! This is my solution for building a database system for a movie ticketing platform (like BookMyShow). I've created everything you need to store movie show information and query it easily.

## What's Inside?

Here's what I've put together for you:

```
bookMyShow/
├── README.md                          # You're reading this!
├── DATABASE_DESIGN.md                 # How I thought through the problem
├── DATABASE_DOCUMENTATION.md          # All the technical details
├── SOLUTION_EXPLANATION.md            # Simple explanation of how it works
├── bookmyshow_schema.sql              # P1: Creates all tables + sample data
└── query_shows_by_date_theatre.sql    # P2: Query to get shows by date & theatre
```

## What I Had to Build

### Part 1 (P1): Design the Database
- Figure out what information we need to store (theatres, movies, showtimes, etc.)
- Create tables that follow database rules (normalization)
- Write SQL to create everything
- Add some sample data so you can test it

### Part 2 (P2): Write the Query
- Create a query that shows all movies playing at a specific theatre on a specific date
- Make sure it shows the showtimes too

## Getting Started (Super Simple!)

### Step 1: Create the Database

Just open MySQL and run:
```sql
CREATE DATABASE bookmyshow;
USE bookmyshow;
```

### Step 2: Run My SQL File

You can do this two ways:

**Option A - From command line:**
```bash
mysql -u your_username -p bookmyshow < bookmyshow_schema.sql
```

**Option B - Inside MySQL:**
```sql
SOURCE bookmyshow_schema.sql;
```

This will create all the tables and add sample data automatically.

### Step 3: Try the Query!

Here's a quick example to see all shows at PVR: Nexus on April 25, 2024:

```sql
SELECT 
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
    t.theatre_name LIKE '%PVR: Nexus%'
    AND s.show_date = '2024-04-25'
ORDER BY 
    m.movie_name ASC,
    s.show_time ASC;
```

## What I Built

I created 7 tables to store everything:

**Main Tables:**
- `theatres` - Where movies play (like "PVR: Nexus")
- `movies` - What movies exist (like "Dasara", "Avatar")
- `shows` - When and where movies play (the connection between movies and theatres)

**Helper Tables (to avoid repeating data):**
- `languages` - Telugu, Hindi, English, etc.
- `formats` - 2D, 3D, etc.
- `ratings` - U, UA, A, etc.
- `cinema_technologies` - Dolby 7.1, AT4DGo, etc.

## Why This Design Works

I organized it this way because:

1. **No Duplication** - Each piece of info is stored once. If "Dasara" is playing 10 times, I don't write "Dasara" 10 times - just reference it once!

2. **Easy Updates** - Need to fix a typo in a movie name? Change it in one place, not everywhere.

3. **Fast Queries** - I added indexes (like a book index) so finding data is super quick.

4. **Data Safety** - Can't accidentally create invalid data (like a show for a movie that doesn't exist).

5. **Follows Best Practices** - All the normalization rules (1NF, 2NF, 3NF, BCNF) are followed properly.

## What's Included

I've added sample data so you can test right away:
- 4 different theatres in Bangalore
- 6 movies (matching what you see in the screenshot)
- Multiple showtimes across different dates
- All the languages, formats, ratings, and technologies you need

## Quick Test

After running the schema file, you can check if everything loaded correctly:

```sql
SELECT 'Theatres' AS table_name, COUNT(*) AS row_count FROM theatres
UNION ALL
SELECT 'Movies', COUNT(*) FROM movies
UNION ALL
SELECT 'Shows', COUNT(*) FROM shows;
```

This should show you how many rows are in each table.

## Want More Details?

- **DATABASE_DOCUMENTATION.md** - All the technical stuff, table structures, and explanations
- **DATABASE_DESIGN.md** - My thought process and design decisions
- **SOLUTION_EXPLANATION.md** - A simple explanation of how everything works together

## Important Notes

- All SQL works with MySQL (tested and ready!)
- Dates are in format: 'YYYY-MM-DD' (like '2024-04-25')
- Times are stored as 'HH:MM:SS' but can be displayed nicely
- Foreign keys are set up to keep data consistent

## Files You'll Need

1. **bookmyshow_schema.sql** - Run this first! Creates everything.
2. **query_shows_by_date_theatre.sql** - Different ways to query the data (P2 solution)

That's it! Everything is ready to go. Just run the SQL file and you're good to test it out! 🎬
