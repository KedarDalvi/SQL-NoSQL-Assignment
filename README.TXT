📄 README.TXT

Course: CS6.302 – Software System Development
Assignment 1 – SQL and NoSQL
Roll No: 2025204026

📂 Submission Structure


2025204026_A1/
│── Q1/
│    ├── Q1a.sql
│    ├── Q1b.sql
│    ├── Q1c.sql
│
│── Q2/
│    ├── Q2a_daily average temperature per city by month.js
│    ├── Q2a_monthAvgTemp.js
│    ├── Q2a_Hottest&ColdestCities.js
│    ├── Q2b_Hottest and Coldest Days Nationwide.js
│    ├── Q2b_Compare City’s temperature and weather data (rain or not).js
│    ├── Q2b_7-day moving average for one given city.js
│
│── README.TXT

📝 Execution Instructions

Q1 (SQL):

Use MYSQL.

Import StudentExams table from dataset1.

Run queries from Q1a.sql, Q1b.sql, Q1c.sql sequentially.

For stored procedure (Q1c.sql), execute:

CALL GetStudentPerformanceSummaryByID('<StudentID>');

-----------------------------------------------------------------------------------

Q2 (NoSQL):

Use MongoDB (mongosh).

Import dataset2 using mongoimport into india_weather database.

Run .js scripts inside mongosh with:

load("Q2a_monthAvgTemp.js")

-----------------------------------------------------------------------------------
📌 Assumptions

Q1a (Admission Funnel)

Turnaround time = time difference between consecutive stages:

1st → 2nd

2nd → 3rd

3rd → 4th

For the last stage, since there’s no next stage, turnaround time is NULL.

Each student progresses through stages in chronological order (based on ExamDateTime).

-----------------------------------------------------------------------------------

Q1b (Pass and Fail Rate)

Status contains only Pass/Fail values.

Pass/fail rates are calculated as percentages within each subgroup (Gender, City, Age Band).

Age bands used: 18–20, 21–23, 24–25; others go into “Other”.

Each student appears once per stage; duplicates assumed not to exist.

No normalization for spelling (e.g., “Delhi” vs “delhi” are treated separately).

Percentages rounded to two decimal places.

-----------------------------------------------------------------------------------

Q1c (Stored Procedure)

Peers = all other students attempting the same stage (excluding the selected student).

Age is used in raw values, not grouped into bands.

Peer comparisons use pass/fail counts + percentages.

If no peers exist for a stage, pass/fail rates = 0.

Temporary table StudentStages is created fresh per run and dropped afterward.

Comparisons are within the same stage only.

-----------------------------------------------------------------------------------

Q2a (Temperature Analysis)

Dates are stored as ISO strings "YYYY-MM-DD".

temp.avg_c is used for averages.

Daily average = per city per date.

Monthly average = per city per month.

Hottest/coldest city determined by highest/lowest average temperature across Jan–Jun 2025.

-----------------------------------------------------------------------------------

Q2b (Advanced Weather Analysis)

Top 5 hottest/coldest days:

Hottest = top 5 days with highest temp.max_c.

Coldest = top 5 days with lowest temp.min_c.

Rain check:

Join temperatures with weather by city and date.

If precip_mm > 0 or condition = 'Rain', isRaining = true.

-----------------------------------------------------------------------------------

Q2c 7-day moving average:

Uses MongoDB $setWindowFields.

Calculated as rolling average of the current day + past 6 days.

Example: for Mumbai, trend shows short-term fluctuations.

-----------------------------------------------------------------------------------

📢 Declaration

I have used LLM (ChatGPT) to assist in:

SQL/NoSQL query formulation

Explanation of assumptions and documentation formatting
