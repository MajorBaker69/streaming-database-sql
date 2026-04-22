/*
 * File: queries.sql
 * Author: Ryan Baker
 * Course: IFT 200 - Information Modeling, Storage & Retrieval
 * Institution: Arizona State University
 * Description: SELECT queries, JOINs, and DML statements
 *              for the On-Demand Streaming Platform database.
 */

-- ============================================================
-- DML OPERATIONS (INSERT, UPDATE, DELETE)
-- ============================================================

-- Insert a new student record
INSERT INTO STUDENT (Name, Student_number, Class, Major)
VALUES ('John', 25, 1, 'Math');

-- Update a student's class level
UPDATE STUDENT
SET Class = 2
WHERE Name = 'Smith' AND Student_number = 17;

-- Insert a new course
INSERT INTO COURSE (Course_name, Course_number, Credit_hours, Department)
VALUES ('Big Data', 'IFT410', 3, 'IFT');

-- Delete a grade report then the student (order matters for FK constraints)
DELETE FROM GRADE_REPORT
WHERE Student_number = 17;

DELETE FROM STUDENT
WHERE Name = 'Smith' AND Student_number = 17;

-- Insert a grade report entry
INSERT INTO GRADE_REPORT (Student_number, Section_identifier, Grade)
VALUES (17, 85, 'B');


-- ============================================================
-- SELECT QUERIES
-- ============================================================

-- Retrieve all video items
SELECT *
FROM dbo.VIDEOITEM;

-- ============================================================
-- Parameterized query: Filter videos by subscription level
-- Returns only videos accessible at or below a given tier
-- 1 = Basic, 2 = Advanced, 3 = Unlimited
-- ============================================================
DECLARE @SubLevel INT = 2;

SELECT
    VIDEO_ID,
    TITLE,
    DESCRIPTION,
    RELEASE_DATE,
    DURATION_MINUTES,
    RATING,
    SUBSCRIPTION_LEVEL
FROM dbo.VIDEOITEM
WHERE SUBSCRIPTION_LEVEL <= @SubLevel
ORDER BY
    SUBSCRIPTION_LEVEL,
    TITLE;

-- ============================================================
-- JOIN query: Retrieve customer subscription details
-- Joins CUSTOMER and SUBSCRIPTION tables on CustomerID
-- ============================================================
DECLARE @CustomerID INT = 1;

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    s.SubscriptionID,
    s.SubscriptionName,
    s.MONTHLYFEE
FROM dbo.CUSTOMER c
JOIN dbo.SUBSCRIPTION s
    ON c.CustomerID = s.CustomerID
WHERE c.CustomerID = @CustomerID;
