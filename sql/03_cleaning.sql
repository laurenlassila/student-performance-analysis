-- Row count
SELECT COUNT(*) FROM student_performance;

-- Check for duplicate records
SELECT StudentID, COUNT(*)
FROM student_performance
GROUP BY StudentID
HAVING COUNT(*) > 1;

-- Check for missing values
SELECT
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN Ethnicity IS NULL THEN 1 ELSE 0 END) AS missing_ethnicity,
    SUM(CASE WHEN ParentalEducation IS NULL THEN 1 ELSE 0 END) AS missing_parental_education,
    SUM(CASE WHEN StudyTimeWeekly IS NULL THEN 1 ELSE 0 END) AS missing_study_time_weekly,
    SUM(CASE WHEN Absences IS NULL THEN 1 ELSE 0 END) AS missing_absences,
    SUM(CASE WHEN Tutoring IS NULL THEN 1 ELSE 0 END) AS missing_tutoring,
    SUM(CASE WHEN ParentalSupport IS NULL THEN 1 ELSE 0 END) AS missing_parental_support,
    SUM(CASE WHEN Extracurricular IS NULL THEN 1 ELSE 0 END) AS missing_extracurricular,
    SUM(CASE WHEN Sports IS NULL THEN 1 ELSE 0 END) AS missing_sports,
    SUM(CASE WHEN Music IS NULL THEN 1 ELSE 0 END) AS missing_music,
    SUM(CASE WHEN Volunteering IS NULL THEN 1 ELSE 0 END) AS missing_volunteering,
    SUM(CASE WHEN GPA IS NULL THEN 1 ELSE 0 END) AS missing_gpa,
    SUM(CASE WHEN GradeClass IS NULL THEN 1 ELSE 0 END) AS missing_grade_class
FROM student_performance;

-- Validate continuous data
SELECT *                            -- age (0-80)
FROM student_performance
WHERE Age NOT BETWEEN 15 AND 18;

SELECT *                            -- study time weekly (> 0)
FROM student_performance
WHERE StudyTimeWeekly < 0;

SELECT *                            -- absences (> 0)
FROM student_performance
WHERE Absences < 0;

SELECT *                            -- gpa (0-4.0)
FROM student_performance
WHERE GPA NOT BETWEEN 0 AND 4;

-- Validate categorical data
SELECT Gender, COUNT(*)             -- gender (0 - male, 1 - female) 
FROM student_performance
GROUP BY Gender
ORDER BY Gender ASC;

SELECT Ethnicity, COUNT(*)          -- ethnicity (0 - caucasian, 1 - african american, 2 - asian, 3 - other) 
FROM student_performance
GROUP BY Ethnicity
ORDER BY Ethnicity ASC;

SELECT ParentalEducation, COUNT(*)  -- parental education (0 - none, 1 - high school, 2 - some college, 3 - bachelor's, 4 - higher)
FROM student_performance
GROUP BY ParentalEducation
ORDER BY ParentalEducation ASC;

SELECT Tutoring, COUNT(*)           -- tutoring (0 - no, 1 - yes)
FROM student_performance
GROUP BY Tutoring
ORDER BY Tutoring ASC;

SELECT ParentalSupport, COUNT(*)    -- parental support (0 - none, 1 - low, 2 - moderate, 3 - high, 4 - very high)
FROM student_performance
GROUP BY ParentalSupport
ORDER BY ParentalSupport ASC;

SELECT Extracurricular, COUNT(*)    -- extracurricular (0 - no, 1 - yes)
FROM student_performance
GROUP BY Extracurricular
ORDER BY Extracurricular ASC;

SELECT Sports, COUNT(*)             -- sports (0 - no, 1 - yes) 
FROM student_performance
GROUP BY Sports
ORDER BY Sports ASC;

SELECT Music, COUNT(*)              -- music (0 - no, 1 - yes) 
FROM student_performance
GROUP BY Music
ORDER BY Music ASC;

SELECT Volunteering, COUNT(*)       -- volunteering (0 - no, 1 - yes)
FROM student_performance
GROUP BY Volunteering
ORDER BY Volunteering ASC;

SELECT GradeClass, COUNT(*)         -- grade class (0 - A, 1 - B, 2 - C, 3 - D, 4 - F)
FROM student_performance
GROUP BY GradeClass
ORDER BY GradeClass ASC;
