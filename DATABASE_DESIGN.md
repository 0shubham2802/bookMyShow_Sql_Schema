# BookMyShow Database Design - My Approach

## What We're Building

I'm building a database system for a movie ticketing platform (like BookMyShow) where people can:
- See which theatres are available
- Check what movies are playing at each theatre
- Look at showtimes for the next 7 days
- View all the movie details (language, format, rating, technology)

## How I Approached This

### Step 1: Figure Out What We Need to Store

Looking at the screenshot you provided, I identified these main things we need to track:

1. **Theatres** - Where movies play (like "PVR: Nexus")
2. **Movies** - The actual films (like "Dasara", "Kisi Ka Bhai Kisi Ki Jaan")
3. **Shows** - When and where a specific movie plays (the connection piece!)
4. **Cinema Technologies** - The fancy audio/visual stuff (like "4K Dolby 7.1", "AT4DGo")
5. **Languages** - What language the movie is in (Telugu, Hindi, English, etc.)
6. **Formats** - How it's displayed (2D, 3D)
7. **Ratings** - The age rating (UA, U, A, etc.)

### Step 2: Design Tables Following Normalization Rules

Okay, so I had to follow these database rules (called normalization). Let me explain them simply:

- **1NF (First Normal Form)**: Each column should have one value, not a list. Like "Telugu" not "Telugu, Hindi, English"
- **2NF (Second Normal Form)**: Everything in a row should be about that specific row's main thing (the primary key)
- **3NF (Third Normal Form)**: Don't store things that depend on other things in the same table - put them in separate tables instead
- **BCNF (Boyce-Codd Normal Form)**: This is like 3NF but even stricter - every "determinant" (thing that determines another thing) should be a key

### Step 3: Table Structure Design

So I ended up creating 7 tables:

**Main Tables:**
1. **theatres** - All the theatre information
2. **movies** - All the movie information
3. **shows** - This is the star! It links everything together - movies, theatres, dates, times, and technologies

**Reference Tables (to avoid repeating data):**
4. **languages** - Just a list of languages
5. **formats** - Just a list of formats (2D, 3D)
6. **ratings** - Just a list of ratings (UA, U, A)
7. **cinema_technologies** - Just a list of technologies

### Step 4: How Things Connect (Relationships)

Here's how everything relates to each other:
- One theatre can have many shows (obviously - it shows multiple movies!)
- One movie can be shown in many theatres (same movie, different locations)
- One show belongs to exactly one movie and one theatre (specific time and place)
- One show has one cinema technology (like Dolby 7.1)
- One movie has one language, one format, one rating (these don't change per show)

### Step 5: What the System Needs to Do

I made sure the design can handle these scenarios:
1. **List next 7 dates** - Show dates from today onwards (like in the screenshot)
2. **Get shows for a date and theatre** - The main query! Filter by date and theatre
3. **Show movie details** - Connect with movies, languages, formats, ratings tables
4. **Show technology info** - Connect with cinema_technologies table

## What I Actually Built

1. ✅ Created SQL file with all table creation statements
2. ✅ Added sample data so you can test it right away
3. ✅ Wrote the main query (P2) to list shows for a given date and theatre
4. ✅ Created documentation explaining everything
5. ✅ Made sure all queries work with MySQL (tested and ready!)

Everything is ready to go! Just run the SQL file and you're good to test it out.
