# BookMyShow Database Documentation

## Table of Contents
1. [Entity List](#entity-list)
2. [Table Structures](#table-structures)
3. [Normalization Analysis](#normalization-analysis)
4. [Sample Data](#sample-data)
5. [Query Solutions](#query-solutions)

---

## Entity List

### Core Entities

1. **Theatres** - Cinema locations where movies are shown
2. **Movies** - Film information and metadata
3. **Shows** - Specific movie screenings (links movies to theatres with date/time)

### Reference Entities (Lookup Tables)

4. **Languages** - Movie languages (Telugu, Hindi, English, etc.)
5. **Formats** - Display formats (2D, 3D, 4DX, IMAX)
6. **Ratings** - Movie ratings (U, UA, A, S)
7. **Cinema Technologies** - Audio/visual systems (Dolby 7.1, AT4DGo, etc.)

---

## Table Structures

### 1. `theatres` Table

**Purpose**: Stores cinema/theatre information

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| theatre_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each theatre |
| theatre_name | VARCHAR(200) | NOT NULL | Name of the theatre (e.g., "PVR: Nexus") |
| location | VARCHAR(200) | NULL | Physical location/address |
| city | VARCHAR(100) | NULL | City where theatre is located |
| state | VARCHAR(100) | NULL | State where theatre is located |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Indexes**: 
- `idx_theatre_name` on `theatre_name`
- `idx_city` on `city`

**Sample Rows**:
```
theatre_id | theatre_name              | location                    | city      | state
-----------|---------------------------|-----------------------------|-----------|----------
1          | PVR: Nexus (Forum Mall)   | Forum Mall, Koramangala     | Bangalore | Karnataka
2          | PVR: Orion Mall           | Orion Mall, Malleswaram     | Bangalore | Karnataka
```

---

### 2. `movies` Table

**Purpose**: Stores movie information

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| movie_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each movie |
| movie_name | VARCHAR(200) | NOT NULL | Name of the movie |
| language_id | INT | NOT NULL, FOREIGN KEY | Reference to languages table |
| format_id | INT | NOT NULL, FOREIGN KEY | Reference to formats table |
| rating_id | INT | NOT NULL, FOREIGN KEY | Reference to ratings table |
| release_date | DATE | NULL | Movie release date |
| duration_minutes | INT | NULL | Movie duration in minutes |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Foreign Keys**:
- `language_id` → `languages(language_id)`
- `format_id` → `formats(format_id)`
- `rating_id` → `ratings(rating_id)`

**Indexes**: 
- `idx_movie_name` on `movie_name`

**Sample Rows**:
```
movie_id | movie_name                    | language_id | format_id | rating_id | release_date | duration_minutes
---------|-------------------------------|-------------|-----------|-----------|--------------|-----------------
1        | Dasara                        | 1           | 1         | 2         | 2023-03-30   | 145
2        | Kisi Ka Bhai Kisi Ki Jaan     | 2           | 1         | 2         | 2023-04-21   | 165
3        | Tu Jhoothi Main Makkaar       | 2           | 1         | 2         | 2023-03-08   | 160
```

---

### 3. `shows` Table

**Purpose**: Main junction table linking movies, theatres, dates, times, and technologies

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| show_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each show |
| theatre_id | INT | NOT NULL, FOREIGN KEY | Reference to theatres table |
| movie_id | INT | NOT NULL, FOREIGN KEY | Reference to movies table |
| show_date | DATE | NOT NULL | Date of the show |
| show_time | TIME | NOT NULL | Time of the show |
| technology_id | INT | NOT NULL, FOREIGN KEY | Reference to cinema_technologies table |
| is_available | BOOLEAN | DEFAULT TRUE | Whether tickets are available (TRUE = green, FALSE = gray) |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Foreign Keys**:
- `theatre_id` → `theatres(theatre_id)` ON DELETE CASCADE
- `movie_id` → `movies(movie_id)` ON DELETE CASCADE
- `technology_id` → `cinema_technologies(technology_id)` ON DELETE RESTRICT

**Indexes**: 
- `idx_show_date` on `show_date`
- `idx_theatre_date` on `(theatre_id, show_date)`
- `idx_show_datetime` on `(show_date, show_time)`
- `UNIQUE KEY unique_show` on `(theatre_id, movie_id, show_date, show_time)`

**Sample Rows**:
```
show_id | theatre_id | movie_id | show_date  | show_time | technology_id | is_available
--------|------------|----------|------------|-----------|---------------|-------------
1       | 1          | 1        | 2024-04-25 | 12:15:00  | 1             | TRUE
2       | 1          | 2        | 2024-04-25 | 13:00:00  | 2             | FALSE
3       | 1          | 2        | 2024-04-25 | 16:10:00  | 2             | TRUE
```

---

### 4. `languages` Table

**Purpose**: Reference table for movie languages

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| language_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| language_name | VARCHAR(50) | NOT NULL, UNIQUE | Name of the language |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Sample Rows**:
```
language_id | language_name
------------|---------------
1           | Telugu
2           | Hindi
3           | English
```

---

### 5. `formats` Table

**Purpose**: Reference table for display formats

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| format_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| format_name | VARCHAR(10) | NOT NULL, UNIQUE | Format name (2D, 3D, etc.) |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Sample Rows**:
```
format_id | format_name
----------|-------------
1         | 2D
2         | 3D
3         | 4DX
4         | IMAX
```

---

### 6. `ratings` Table

**Purpose**: Reference table for movie ratings

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| rating_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| rating_code | VARCHAR(10) | NOT NULL, UNIQUE | Rating code (U, UA, A, S) |
| rating_description | VARCHAR(100) | NULL | Description of the rating |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Sample Rows**:
```
rating_id | rating_code | rating_description
----------|-------------|-------------------
1         | U           | Unrestricted Public Exhibition
2         | UA          | Parental Guidance for children below 12 years
3         | A           | Restricted to adults
```

---

### 7. `cinema_technologies` Table

**Purpose**: Reference table for audio/visual technologies

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| technology_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| technology_name | VARCHAR(100) | NOT NULL, UNIQUE | Technology name |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |

**Sample Rows**:
```
technology_id | technology_name
--------------|-----------------
1             | 4K Dolby 7.1
2             | 4K AT4DGo
3             | Dolby 7.1
4             | Playhouse 4K
```

---

## Normalization Analysis

### First Normal Form (1NF) ✅

**Rule**: Each column contains atomic (indivisible) values.

**Compliance**:
- All columns store single, atomic values
- No arrays, lists, or composite values
- Example: `show_time` stores a single TIME value, not multiple times

### Second Normal Form (2NF) ✅

**Rule**: All non-key attributes must fully depend on the primary key.

**Compliance**:
- **shows table**: All attributes (theatre_id, movie_id, show_date, show_time, technology_id, is_available) are functionally dependent on `show_id`
- **movies table**: All attributes depend on `movie_id`; language_id, format_id, rating_id are foreign keys (not partial dependencies)
- **theatres table**: All attributes depend on `theatre_id`

### Third Normal Form (3NF) ✅

**Rule**: No transitive dependencies (no attribute depends on another non-key attribute).

**Compliance**:
- **movies table**: Instead of storing language_name directly, we use `language_id` (foreign key). This eliminates transitive dependency.
- **shows table**: All attributes directly depend on `show_id`; no transitive dependencies
- Reference tables (languages, formats, ratings, cinema_technologies) are separate to avoid transitive dependencies

### Boyce-Codd Normal Form (BCNF) ✅

**Rule**: Every determinant (attribute that determines another) must be a candidate key.

**Compliance**:
- All determinants in our tables are either primary keys or candidate keys
- Foreign keys reference primary keys (which are candidate keys)
- The UNIQUE constraint on `(theatre_id, movie_id, show_date, show_time)` in shows table ensures no duplicate shows

---

## Sample Data

Sample data has been inserted in the `bookmyshow_schema.sql` file including:

- **6 languages**: Telugu, Hindi, English, Tamil, Kannada, Malayalam
- **4 formats**: 2D, 3D, 4DX, IMAX
- **4 ratings**: U, UA, A, S
- **6 cinema technologies**: 4K Dolby 7.1, 4K AT4DGo, Dolby 7.1, Playhouse 4K, Dolby Atmos, IMAX 3D
- **4 theatres**: Various PVR, INOX, and Cinepolis locations in Bangalore
- **6 movies**: Dasara, Kisi Ka Bhai Kisi Ki Jaan, Tu Jhoothi Main Makkaar, Avatar: The Way of Water, Pathaan, Varisu
- **Multiple shows**: Shows across different dates for different theatres

---

## Query Solutions

### P1: Table Creation and Sample Data

**File**: `bookmyshow_schema.sql`

This file contains:
1. DROP TABLE statements (for clean setup)
2. CREATE TABLE statements for all 7 tables
3. Foreign key constraints
4. Indexes for performance
5. Sample data INSERT statements

**To execute**:
```sql
SOURCE bookmyshow_schema.sql;
```
Or in MySQL command line:
```bash
mysql -u username -p database_name < bookmyshow_schema.sql
```

### P2: Query to List Shows by Date and Theatre

**File**: `query_shows_by_date_theatre.sql`

This file contains 4 different query methods:

1. **Method 1**: Using theatre_id and date (simple SELECT)
2. **Method 2**: Using theatre name and date (more user-friendly)
3. **Method 3**: Stored procedure (recommended for production)
4. **Method 4**: Get next 7 days of shows

**Example Usage**:

```sql
-- Using theatre name and date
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

**Expected Output** (matching the screenshot):
```
movie_name              | movie_with_rating              | language_format | show_time_formatted | cinema_technology | is_available
------------------------|--------------------------------|-----------------|---------------------|--------------------|-------------
Dasara                  | Dasara(UA)                     | Telugu, 2D      | 12:15 PM           | 4K Dolby 7.1       | TRUE
Kisi Ka Bhai Kisi Ki... | Kisi Ka Bhai Kisi Ki Jaan(UA)  | Hindi, 2D       | 01:00 PM           | 4K AT4DGo          | FALSE
Kisi Ka Bhai Kisi Ki... | Kisi Ka Bhai Kisi Ki Jaan(UA)  | Hindi, 2D       | 04:10 PM           | 4K AT4DGo          | TRUE
...
```

---

## Database Relationships

```
theatres (1) ────────< (many) shows
movies (1) ──────────< (many) shows
languages (1) ───────< (many) movies
formats (1) ─────────< (many) movies
ratings (1) ─────────< (many) movies
cinema_technologies (1) ─< (many) shows
```

**Relationship Types**:
- One theatre can have many shows
- One movie can be shown in many theatres (many shows)
- One movie has one language, one format, one rating
- One show has one movie, one theatre, one technology

---

## Key Design Decisions

1. **Separate Reference Tables**: Languages, formats, ratings, and technologies are in separate tables to:
   - Follow normalization rules
   - Avoid data redundancy
   - Make updates easier (change rating description in one place)

2. **Shows as Junction Table**: The `shows` table connects:
   - Which movie is playing
   - At which theatre
   - On what date and time
   - With which technology
   - Whether it's available

3. **is_available Flag**: Represents the green (available) vs gray (unavailable) buttons in the UI

4. **Unique Constraint**: Prevents duplicate shows (same movie, same theatre, same date, same time)

5. **Indexes**: Added for performance on frequently queried columns (theatre_id, show_date, movie_name)

---

## Testing the Queries

1. **Create the database**:
   ```sql
   CREATE DATABASE bookmyshow;
   USE bookmyshow;
   ```

2. **Run the schema file**:
   ```sql
   SOURCE bookmyshow_schema.sql;
   ```

3. **Test P2 query**:
   ```sql
   SOURCE query_shows_by_date_theatre.sql;
   -- Then run one of the queries with your parameters
   ```

---

## Notes

- All queries are MySQL-compatible
- Date format used: 'YYYY-MM-DD' (MySQL standard)
- Time format: 'HH:MM:SS' (24-hour) or formatted as 'HH:MM AM/PM'
- Foreign keys use ON DELETE CASCADE for shows (if theatre/movie deleted, shows deleted)
- Foreign keys use ON DELETE RESTRICT for reference tables (prevents deletion if in use)
