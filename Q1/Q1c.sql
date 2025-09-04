/*
	Assumptions:
	1.Peers are considered as all other students who attempted the same stage, excluding the given StudentID.
	2.Age is used in its original value and not grouped into ranges.
	3.For peer comparison, instead of averages, we are using pass/fail counts and percentages as the performance measure.
	4.In cases where no peers exist for a stage, pass/fail rates are recorded as 0 to handle division safely.
	5.The temporary table StudentStages is created fresh for each execution and dropped at the end to avoid conflicts.
	6.All comparisons are made within the same stage only and not across different stages.
	
*/

DELIMITER $$

CREATE PROCEDURE GetStudentPerformanceSummaryByID(IN in_StudentID VARCHAR(20))
BEGIN
    -- Drop temp table if it exists (good practice)
    DROP TEMPORARY TABLE IF EXISTS StudentStages;

    -- Temporary table for student's own stages
    CREATE TEMPORARY TABLE StudentStages AS
    SELECT 
        Stage,
        ExamDateTime,
        Status,
        Gender,
        City,
        Age
    FROM StudentExams
    WHERE StudentID = in_StudentID;

    -- Compare with peers
    SELECT 
        ss.Stage,
        ss.Status AS StudentStatus,
        ss.ExamDateTime AS StudentExamDateTime,
        
        -- Peer stats by Gender
        ss.Gender,
        SUM(CASE WHEN se.Status = 'Pass' THEN 1 ELSE 0 END) AS PeerPassCount_Gender,
        SUM(CASE WHEN se.Status = 'Fail' THEN 1 ELSE 0 END) AS PeerFailCount_Gender,
        CASE WHEN COUNT(*) > 0 
             THEN ROUND(100.0 * SUM(CASE WHEN se.Status = 'Pass' THEN 1 ELSE 0 END) / COUNT(*), 2) 
             ELSE 0 END AS PeerPassRate_Gender,
        CASE WHEN COUNT(*) > 0 
             THEN ROUND(100.0 * SUM(CASE WHEN se.Status = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) 
             ELSE 0 END AS PeerFailRate_Gender,
        
        -- Peer stats by City
        ss.City,
        SUM(CASE WHEN se.Status = 'Pass' THEN 1 ELSE 0 END) AS PeerPassCount_City,
        SUM(CASE WHEN se.Status = 'Fail' THEN 1 ELSE 0 END) AS PeerFailCount_City,
        CASE WHEN COUNT(*) > 0 
             THEN ROUND(100.0 * SUM(CASE WHEN se.Status = 'Pass' THEN 1 ELSE 0 END) / COUNT(*), 2) 
             ELSE 0 END AS PeerPassRate_City,
        CASE WHEN COUNT(*) > 0 
             THEN ROUND(100.0 * SUM(CASE WHEN se.Status = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) 
             ELSE 0 END AS PeerFailRate_City,
        
        -- Peer stats by Age
        ss.Age,
        SUM(CASE WHEN se.Status = 'Pass' THEN 1 ELSE 0 END) AS PeerPassCount_Age,
        SUM(CASE WHEN se.Status = 'Fail' THEN 1 ELSE 0 END) AS PeerFailCount_Age,
        CASE WHEN COUNT(*) > 0 
             THEN ROUND(100.0 * SUM(CASE WHEN se.Status = 'Pass' THEN 1 ELSE 0 END) / COUNT(*), 2) 
             ELSE 0 END AS PeerPassRate_Age,
        CASE WHEN COUNT(*) > 0 
             THEN ROUND(100.0 * SUM(CASE WHEN se.Status = 'Fail' THEN 1 ELSE 0 END) / COUNT(*), 2) 
             ELSE 0 END AS PeerFailRate_Age
        
    FROM StudentStages ss
    JOIN StudentExams se
        ON ss.Stage = se.Stage
       AND se.StudentID <> in_StudentID
    GROUP BY ss.Stage, ss.Status, ss.Gender, ss.City, ss.Age, ss.ExamDateTime;

    -- Cleanup
    DROP TEMPORARY TABLE IF EXISTS StudentStages;
END$$

DELIMITER ;

CALL GetStudentPerformanceSummaryByID('S202500009');
