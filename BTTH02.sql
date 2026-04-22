CREATE DATABASE BTTH02;
USE BTTH02;

SELECT Name, Score
FROM students
WHERE Score > (
    SELECT AVG(Score)
    FROM students
);

SELECT ClassId, AVG(Score) AS AverageScore
FROM students
GROUP BY ClassId
HAVING AVG(Score) > (
    SELECT AVG(Score) * 1.2
    FROM students
);

