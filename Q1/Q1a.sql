/*
Assumption:
1. We have to calculate the AVG(TurnAroundTime) between each stage
   - 1st -> 2nd
   - 2nd -> 3rd
   - 3rd -> 4th
2. In the last stage (final round), since there is no next stage,
   the AVG(TurnAroundTime) will be NULL.
*/
USE SQLNoSQLAssignment;
SELECT 
    s1.Stage AS CurrentStage,
    COUNT(DISTINCT s1.StudentID) AS NoOfApplicants,
    COUNT(CASE WHEN s1.Status = 'Pass' THEN 1 END) AS ProgressedStudents,
    COUNT(CASE WHEN s1.Status = 'Fail' THEN 1 END) AS DroppedStudents,
    ROUND(AVG(TIMESTAMPDIFF(HOUR, s1.ExamDateTime, s2.ExamDateTime)), 2) AS AvgTurnaroundTime_Hours
FROM StudentExams s1
LEFT JOIN StudentExams s2
     ON s1.StudentID = s2.StudentID
    AND s2.ExamDateTime > s1.ExamDateTime
WHERE NOT EXISTS (
     SELECT 1 FROM StudentExams s3
     WHERE s3.StudentID = s1.StudentID
       AND s3.ExamDateTime > s1.ExamDateTime
       AND s3.ExamDateTime < s2.ExamDateTime
)
GROUP BY s1.Stage
ORDER BY MIN(s1.ExamDateTime);



