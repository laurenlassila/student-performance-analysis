-- -----------------------------------------------------------------
-- Academic performance overview
-- -----------------------------------------------------------------

-- Average GPA and summary statistics
SELECT 
    ROUND(AVG(GPA), 2) AS average_gpa,      -- average gpa
    ROUND(MIN(GPA), 2) AS minimum_gpa,      -- minimum gpa
    ROUND(MAX(GPA), 2) AS maximum_gpa       -- maximum gpa
FROM student_performance;

-- GradeClass distribution
SELECT
    GradeClass,
    COUNT(*) AS student_count,
    CONCAT(
        ROUND(
            COUNT(*) * 100.00 / (SELECT COUNT(*) FROM student_performance), 
            2
        ),
        '%'
     ) AS percentage_of_students
FROM student_performance
GROUP BY GradeClass
ORDER BY GradeClass ASC;

-- Percentage of students at risk
SELECT
    CASE
        WHEN GPA < 2.5 THEN 'At Risk'
        ELSE 'On Track'
    END AS risk_status,
    COUNT(*) AS student_count,
    CONCAT(
        ROUND(
            COUNT(*) * 100.00 / (SELECT COUNT(*) FROM student_performance),
            2
        ),
        '%'
    ) AS percentage_of_students
FROM student_performance
GROUP BY risk_status;


-- -----------------------------------------------------------------
-- How do study habits impact academic performance?
-- Variables: StudyTimeWeekly, Absences, Tutoring
-- -----------------------------------------------------------------

-- Study habits by grade class
SELECT
    GradeClass,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa,
    ROUND(AVG(StudyTimeWeekly), 2) AS avg_study_time,
    ROUND(AVG(Absences), 2) AS avg_absences,
    CONCAT(ROUND(AVG(Tutoring) * 100, 2), '%') AS percent_tutoring
FROM student_performance
GROUP BY GradeClass
ORDER BY GradeClass;

-- Average GPA by study time band
SELECT
    CASE
        WHEN StudyTimeWeekly < 5 THEN 'Less than 5 hours'
        WHEN StudyTimeWeekly >= 5 AND StudyTimeWeekly < 10 THEN '5-10 hours'
        WHEN StudyTimeWeekly >= 10 AND StudyTimeWeekly < 15 THEN '10-15 hours'
        WHEN StudyTimeWeekly >= 15 THEN '15+ hours'
    END AS study_time_band,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY study_time_band
ORDER BY
    CASE
        WHEN study_time_band = 'Less than 5 hours' THEN 1
        WHEN study_time_band = '5-10 hours' THEN 2
        WHEN study_time_band = '10-15 hours' THEN 3
        WHEN study_time_band = '15+ hours' THEN 4
    END;

-- Average GPA by absence band
SELECT
    CASE
        WHEN Absences < 5 THEN 'Less than 5 absences'
        WHEN Absences >= 5 AND Absences < 10 THEN '5-10 absences'
        WHEN Absences >= 10 AND Absences < 15 THEN '10-15 absences'
        WHEN Absences >= 15 AND Absences < 20 THEN '15-20 absences'
        WHEN Absences >= 20 THEN '20+ absences'
    END AS absence_band,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY absence_band
ORDER BY
    CASE
        WHEN absence_band = 'Less than 5 absences' THEN 1
        WHEN absence_band = '5-10 absences' THEN 2
        WHEN absence_band = '10-15 absences' THEN 3
        WHEN absence_band = '15-20 absences' THEN 4
        WHEN absence_band = '20+ absences' THEN 5
    END;

-- Average GPA by tutoring status
SELECT
    CASE
        WHEN Tutoring = 1 THEN 'Receives Tutoring'
        ELSE 'Does Not Receive Tutoring'
    END AS tutoring_status,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY tutoring_status
ORDER BY tutoring_status DESC;

-- -----------------------------------------------------------------
-- How does parental involvement impact academic performance?
-- Variables: ParentalSupport, ParentalEducation
-- -----------------------------------------------------------------

-- Combined parental involvement summary by grade class
SELECT
    GradeClass,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa,
    ROUND(AVG(ParentalSupport), 2) AS avg_support_score,
    ROUND(AVG(ParentalEducation), 2) AS avg_education_score
FROM student_performance
GROUP BY GradeClass
ORDER BY GradeClass;

-- Average GPA by parental support level
SELECT
    CASE
        WHEN ParentalSupport = 0 THEN 'None'
        WHEN ParentalSupport = 1 THEN 'Low'
        WHEN ParentalSupport = 2 THEN 'Moderate'
        WHEN ParentalSupport = 3 THEN 'High'
        WHEN ParentalSupport = 4 THEN 'Very High'
    END AS parental_support_level,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY parental_support_level
ORDER BY 
    CASE
        WHEN parental_support_level = 'None' THEN 1
        WHEN parental_support_level = 'Low' THEN 2
        WHEN parental_support_level = 'Moderate' THEN 3
        WHEN parental_support_level = 'High' THEN 4
        WHEN parental_support_level = 'Very High' THEN 5
    END;

-- Average GPA by parental education level
SELECT
    CASE
        WHEN ParentalEducation = 0 THEN 'None'
        WHEN ParentalEducation = 1 THEN 'High School'
        WHEN ParentalEducation = 2 THEN 'Some College'
        WHEN ParentalEducation = 3 THEN 'Bachelor''s'
        WHEN ParentalEducation = 4 THEN 'Higher'
    END AS parental_education_level,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY parental_education_level
ORDER BY 
    CASE
        WHEN parental_education_level = 'None' THEN 1
        WHEN parental_education_level = 'High School' THEN 2
        WHEN parental_education_level = 'Some College' THEN 3
        WHEN parental_education_level = 'Bachelor''s' THEN 4
        WHEN parental_education_level = 'Higher' THEN 5
    END;


-- -----------------------------------------------------------------
-- How do extracurricular activities impact academic performance?
-- Variables: Extracurricular, Sports, Music, Volunteering
-- -----------------------------------------------------------------

-- Combined activity summary by grade class
SELECT
    GradeClass,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa,
    ROUND(
        AVG(
            Extracurricular +
            Sports +
            Music +
            Volunteering
        ),
        2
    ) AS avg_activity_count,
    CONCAT(ROUND(AVG(Extracurricular) * 100, 2), '%')
        AS percent_extracurricular,
    CONCAT(ROUND(AVG(Sports) * 100, 2), '%')
        AS percent_sports,
    CONCAT(ROUND(AVG(Music) * 100, 2), '%')
        AS percent_music,
    CONCAT(ROUND(AVG(Volunteering) * 100, 2), '%')
        AS percent_volunteering
FROM student_performance
GROUP BY GradeClass
ORDER BY GradeClass;

-- Average GPA by extracurricular participation
SELECT 
    CASE
        WHEN Extracurricular = 1 THEN 'Participates'
        ELSE 'Does Not Participate'
    END AS extracurricular_status,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY Extracurricular
ORDER BY Extracurricular DESC;

-- Average GPA by sports participation
SELECT 
    CASE
        WHEN Sports = 1 THEN 'Participates'
        ELSE 'Does Not Participate'
    END AS sports_status,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY Sports
ORDER BY Sports DESC;

-- Average GPA by music participation
SELECT 
    CASE
        WHEN Music = 1 THEN 'Participates'
        ELSE 'Does Not Participate'
    END AS music_status,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY Music
ORDER BY Music DESC;

-- Average GPA by volunteering participation
SELECT 
    CASE
        WHEN Volunteering = 1 THEN 'Participates'
        ELSE 'Does Not Participate'
    END AS volunteering_status,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY Volunteering
ORDER BY Volunteering DESC;

-- Average GPA by number of activities
SELECT
    Extracurricular +
    Sports +
    Music +
    Volunteering AS activity_count,
    COUNT(*) AS student_count,
    ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_performance
GROUP BY activity_count
ORDER BY activity_count;

-- -----------------------------------------------------------------
-- What characteristics are associated with students at risk?
-- -----------------------------------------------------------------

-- At-risk student profile
SELECT
    CASE
        WHEN GPA < 2.5 THEN 'At Risk'
        ELSE 'On Track'
    END AS risk_status,
    COUNT(*) AS student_count,
    ROUND(AVG(StudyTimeWeekly), 2) AS avg_study_hours,
    ROUND(AVG(absences), 2) AS avg_absences,
    CONCAT(ROUND(AVG(Tutoring) * 100, 2), '%') AS tutoring_rate,
    ROUND(AVG(ParentalSupport), 2) AS avg_parental_support
FROM student_performance
GROUP BY risk_status
ORDER BY risk_status;

-- At-risk rate by study time band
SELECT
    CASE
        WHEN StudyTimeWeekly < 5 THEN 'Less than 5 hours'
        WHEN StudyTimeWeekly >= 5 AND StudyTimeWeekly < 10 THEN '5-10 hours'
        WHEN StudyTimeWeekly >= 10 AND StudyTimeWeekly < 15 THEN '10-15 hours'
        WHEN StudyTimeWeekly >= 15 THEN '15+ hours'
    END AS study_time_band,
    COUNT(*) AS student_count,
    CONCAT(
        ROUND(
            AVG(
                CASE
                    WHEN GPA < 2.5 THEN 1
                    ELSE 0
                END 
            ) * 100,
            2
        ),
        '%'
    ) AS at_risk_rate
FROM student_performance
GROUP BY study_time_band
ORDER BY
    CASE
        WHEN study_time_band = 'Less than 5 hours' THEN 1
        WHEN study_time_band = '5-10 hours' THEN 2
        WHEN study_time_band = '10-15 hours' THEN 3
        WHEN study_time_band = '15+ hours' THEN 4
    END;

-- At-risk rate by absence band
SELECT
    CASE
        WHEN Absences < 5 THEN 'Less than 5 absences'
        WHEN Absences >= 5 AND Absences < 10 THEN '5-10 absences'
        WHEN Absences >= 10 AND Absences < 15 THEN '10-15 absences'
        WHEN Absences >= 15 AND Absences < 20 THEN '15-20 absences'
        WHEN Absences >= 20 THEN '20+ absences'
    END AS absence_band,
    COUNT(*) AS student_count,
    CONCAT(
        ROUND(
            AVG(
                CASE
                    WHEN GPA < 2.5 THEN 1
                    ELSE 0
                END 
            ) * 100,
            2
        ),
        '%'
    ) AS at_risk_rate
FROM student_performance
GROUP BY absence_band
ORDER BY
    CASE
        WHEN absence_band = 'Less than 5 absences' THEN 1
        WHEN absence_band = '5-10 absences' THEN 2
        WHEN absence_band = '10-15 absences' THEN 3
        WHEN absence_band = '15-20 absences' THEN 4
        WHEN absence_band = '20+ absences' THEN 5
    END;

-- At-risk rate by tutoring status
SELECT
    CASE
        WHEN Tutoring = 1 THEN 'Receives Tutoring'
        ELSE 'Does Not Receive Tutoring'
    END AS tutoring_status,
    COUNT(*) AS student_count,
    CONCAT(
        ROUND(
            AVG(
                CASE
                    WHEN GPA < 2.5 THEN 1
                    ELSE 0
                END 
            ) * 100,
            2
        ),
        '%'
    ) AS at_risk_rate
FROM student_performance
GROUP BY tutoring_status
ORDER BY tutoring_status DESC;

-- At-risk rate by parental support level
SELECT
    CASE
        WHEN ParentalSupport = 0 THEN 'None'
        WHEN ParentalSupport = 1 THEN 'Low'
        WHEN ParentalSupport = 2 THEN 'Moderate'
        WHEN ParentalSupport = 3 THEN 'High'
        WHEN ParentalSupport = 4 THEN 'Very High'
    END AS parental_support_level,
    COUNT(*) AS student_count,
    CONCAT(
        ROUND(
            AVG(
                CASE
                    WHEN GPA < 2.5 THEN 1
                    ELSE 0
                END 
            ) * 100,
            2
        ),
        '%'
    ) AS at_risk_rate
FROM student_performance
GROUP BY parental_support_level
ORDER BY
    CASE
        WHEN parental_support_level = 'None' THEN 1
        WHEN parental_support_level = 'Low' THEN 2
        WHEN parental_support_level = 'Moderate' THEN 3
        WHEN parental_support_level = 'High' THEN 4
        WHEN parental_support_level = 'Very High' THEN 5
    END;


-- -----------------------------------------------------------------
-- Key Findings
-- -----------------------------------------------------------------

-- Approximately 70% of students in this dataset were classified as
-- academically at risk (GPA < 2.5).

-- Study habits showed a clear relationship with academic performance.
-- Students with higher GPAs studied more hours per week, had fewer
-- absences, and were more likely to receive tutoring.

-- Parental support was linked to stronger academic performance.
-- Students with higher levels of parental support achieved higher GPAs
-- and lower at-risk rates. Parental education showed little meaningful
-- relationship with academic performance.

-- Extracurricular participation was linked to modestly stronger
-- academic outcomes. Higher-performing students generally participated
-- in more activities, although these relationships were weaker than
-- those observed for study habits and parental support.

-- Analysis of at-risk students revealed that attendance was the
-- strongest differentiator. At-risk students accumulated nearly three
-- times as many absences as students who were on track and were also
-- less likely to receive tutoring, studied fewer hours, and reported
-- lower levels of parental support.

-- Overall, attendance emerged as the most influential factor in this
-- analysis, followed by study habits, parental support, tutoring, and
-- extracurricular participation.


-- -----------------------------------------------------------------
-- Next Steps
-- -----------------------------------------------------------------

-- Develop a classification model to predict whether a student is
-- academically at risk (GPA < 2.5).

-- Use attendance, study habits, parental support, tutoring
-- participation, and extracurricular participation as predictor
-- variables to identify students who may benefit from early
-- intervention.

-- Compare model performance and determine which factors contribute
-- most strongly to academic risk.

