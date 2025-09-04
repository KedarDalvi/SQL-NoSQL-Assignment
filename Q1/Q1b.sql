
/*
	Assumptions:
		1.The Status field contains only two outcomes: Pass and Fail.
	    2.Pass/Fail rates are calculated as a percentage share within each subgroup (Gender, City, or Age Band) for every stage.
		3.Age bands are defined as 18–20, 21–23, and 24–25. Any other ages are grouped under Other.
		4.Each student is counted once per stage; duplicate or repeated records are assumed not to exist.
		5.Cities and genders are used as stored in the dataset without normalization (e.g., “Delhi” and “delhi” are treated differently if both exist).
		6.Percentages are rounded to two decimal places for clarity.
		7.Results are presented together using UNION ALL, with a column (CategoryType) to distinguish whether the breakdown is by Gender, City, or Age Band.
*/
USE SQLNoSQLAssignment;
SELECT 
    Stage,
    'Gender' AS CategoryType,
    Gender AS CategoryValue,
    Status,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY Stage, Gender), 2) AS RatePercent
FROM StudentExams
GROUP BY Stage, Gender, Status

UNION ALL

SELECT 
    Stage,
    'City' AS CategoryType,
    City AS CategoryValue,
    Status,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY Stage, City), 2) AS RatePercent
FROM StudentExams
GROUP BY Stage, City, Status

UNION ALL

SELECT 
    Stage,
    'Ageband' AS CategoryType,
    CASE 
        WHEN Age BETWEEN 18 AND 20 THEN '18-20'
        WHEN Age BETWEEN 21 AND 23 THEN '21-23'
        WHEN Age BETWEEN 24 AND 25 THEN '24-25'
        ELSE 'Other'
    END AS CategoryValue,
    Status,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (
        PARTITION BY Stage,
        CASE 
            WHEN Age BETWEEN 18 AND 20 THEN '18-20'
            WHEN Age BETWEEN 21 AND 23 THEN '21-23'
            WHEN Age BETWEEN 24 AND 25 THEN '24-25'
            ELSE 'Other'
        END
    ), 2) AS RatePercent
FROM StudentExams
GROUP BY Stage, CategoryValue, Status

ORDER BY Stage, CategoryType, CategoryValue, Status;
