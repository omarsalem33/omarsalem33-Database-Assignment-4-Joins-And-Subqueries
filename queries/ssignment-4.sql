-- Task 1
SELECT
	C.Code,
	C.Title,
	D.Name , 
	C.CreditHours,
	C.Price
FROM academic.Courses AS C
INNER JOIN academic.Departments AS D
ON D.Id = C.DepartmentId
WHERE C.IsActive = 1 AND D.IsActive = 1 AND D.IsDeleted = 0
ORDER BY c.Price DESC, C.Code ASC

-- task 2---------------------------------------------------------------------
SELECT 
	D.Code AS [Dept Code],
	D.Name AS [Department],
	C.Code AS [Course Code],
	COALESCE(C.Title, 'No Courses Available') AS [Course] 
FROM academic.Departments AS D
LEFT JOIN academic.Courses AS C
ON D.Id = C.DepartmentId
ORDER BY D.Name ASC, C.Title ASC

-- task 3 ---------------------------------------------------------------------
SELECT 
	S.StudentNumber AS [Student No] ,
	U.FirstName + ' ' +U.LastName AS [Full Name],
	U.Email AS Email,
	COALESCE(NULLIF(LTRIM(RTRIM(U.PhoneNumber)), ''), 'Not Provided') AS Phone,
	S.AdmissionDate,
	DATEDIFF(day, CAST(S.AdmissionDate AS date), CAST(GETUTCDATE() AS date)) AS [Days Since Admission],
	S.CurrentGpa AS GPA
FROM [identity].[StudentProfiles] AS S
LEFT JOIN [identity].[Users] AS U
ON S.UserId = U.Id
ORDER BY s.AdmissionDate DESC , S.StudentNumber ASC 



-- task 4 ---------------------------------------------------------------------
SELECT 
	C.Code AS [Code],
    C.Title AS [Course],
    C.CreditHours AS [Credit Hours],
    C.Price AS [Price]
FROM academic.Courses AS C
WHERE 
	C.IsActive = 1 AND
	NOT EXISTS(
		SELECT 1
		FROM[content].[CourseModules] AS M
		WHERE C.Id = M.CourseId
	)
ORDER BY  C.CreditHours DESC, C.Title ASC


-- task 5 ---------------------------------------------------------------------

SELECT 
	S.StudentNumber AS [Student No],
	I.InvoiceNumber AS Invoice,
	I.TotalAmount AS Total,
	I.PaidAmount AS Paid,
	I.TotalAmount - I.PaidAmount AS Remaining,
	I.DueAtUtc AS [Due (UTC)],
	DATEDIFF(DAY, CAST(GETUTCDATE() AS DATE), CAST(I.DueAtUtc AS DATE)) AS [Days Until Due]
FROM [identity].[StudentProfiles]AS S
INNER JOIN [finance].[Invoices] AS I
ON I.StudentId = S.Id
WHERE
	(I.TotalAmount - I.PaidAmount) > 0 
	AND I.PaidAmount < I.TotalAmount
ORDER BY 
Remaining DESC,
    I.InvoiceNumber ASC;


-- task 6 ---------------------------------------------------------------------
SELECT * FROM  [finance].[Invoices]
select * from[finance].[Payments]

SELECT
    I.InvoiceNumber AS Invoice,
    I.TotalAmount AS [Invoice Total],
    COALESCE(P.Amount, 0.00) AS [Payment],
    P.PaidAtUtc AS [Paid At (UTC)],
    CASE
        WHEN P.Id IS NULL THEN 'No Qualifying Payment'
        ELSE 'Payment Recorded'
    END AS [Status]
FROM [finance].[Invoices] AS I
LEFT JOIN [finance].[Payments] AS P
    ON P.InvoiceId = I.Id
   AND P.Amount >= 500
ORDER BY
    I.InvoiceNumber ASC,
    P.PaidAtUtc DESC;

-- task 7 ---------------------------------------------------------------------
select * from [delivery].[Sections]
select * from [academic].[Courses]
SELECT * FROM delivery.AcademicTerms



SELECT 
	C.Title AS Course,
	CONCAT(C.Code, '-', S.SectionCode) AS Section,
	CONCAT (A.TermCode, ' ', A.AcademicYear) AS Term,
	S.Capacity AS Seats,
	DATEDIFF(day, A.StartDate, A.EndDate)  AS [Term Length (days)]
FROM academic.Courses AS C 
INNER JOIN delivery.Sections AS S
ON C.Id = S.CourseId
INNER JOIN delivery.AcademicTerms AS A
ON S.TermId = A.Id
WHERE C.IsActive = 1
ORDER BY 
	A.StartDate DESC,
	Section ASC


-- task 7 ---------------------------------------------------------------------

SELECT * FROM [identity].[StudentProfiles]
SELECT * FROM  [identity].[Users]
SELECT * FROM delivery.Sections
SELECT * FROM delivery.Enrollments


SELECT
    SP.StudentNumber AS [Student No],
    CONCAT_WS(' ', U.FirstName, U.LastName) AS [Full Name],
    S.SectionCode AS [Section],
    E.EnrolledAtUtc AS [Enrolled At (UTC)],
    E.FinalScore AS [Final Score],
    COALESCE(NULLIF(LTRIM(RTRIM(E.FinalGrade)), ''), 'Pending') AS [Grade]
FROM delivery.Enrollments AS E
INNER JOIN [identity].[StudentProfiles] AS SP
    ON E.StudentId = SP.Id
INNER JOIN [identity].[Users] AS U
    ON SP.UserId = U.Id
INNER JOIN delivery.Sections AS S
    ON E.SectionId = S.Id
ORDER BY
    E.FinalScore DESC,
    SP.StudentNumber ASC;


-- task 8 ---------------------------------------------------------------------
SELECT * FROM [identity].Users
SELECT * FROM [identity].StudentProfiles
SELECT * FROM [delivery].Enrollments
SELECT * FROM [delivery].Sections

SELECT 
	SP.StudentNumber AS [Student No],
	U.FirstName + ' ' + U.LastName AS [FullName],
	S.SectionCode AS [Section],
	E.EnrolledAtUtc AS [Enrolled At (UTC)],
	E.FinalScore AS [Final Score],
	COALESCE(NULLIF(LTRIM(RTRIM(E.FinalGrade)), ''), 'Pending') AS [Grade]
FROM [identity].StudentProfiles AS SP
INNER JOIN [identity].Users U
ON U.Id = SP.UserId
INNER JOIN delivery.Enrollments AS E
ON E.StudentId = SP.Id
INNER JOIN [delivery].Sections AS S
ON E.SectionId = S.Id

ORDER BY [Final Score] DESC,[Student No] ASC


-- task 9 ---------------------------------------------------------------------

	
SELECT
    c.Title AS [Course],
    m.Title AS [Module],
    l.Title AS [Lesson],
    COALESCE(l.EstimatedMinutes, 0) AS [Minutes],
    CASE
        WHEN m.Id IS NULL THEN 'Module Missing'
        WHEN l.Id IS NULL THEN 'Lesson Missing'
        WHEN l.IsPublished = 1 THEN 'Ready'
        ELSE 'Draft'
    END AS [Status]
FROM [academic].[Courses] as c
LEFT JOIN [content].[CourseModules] as m
    ON m.CourseId = c.Id
LEFT JOIN [content].[Lessons] as l
    ON l.ModuleId = m.Id
ORDER BY
    c.Title ASC,
    m.SortOrder ASC,
    l.SortOrder ASC;

-- task 10 ---------------------------------------------------------------------

select * from [delivery].[SectionInstructors]
select * from [identity].[InstructorProfiles]

SELECT
    i.EmployeeNumber AS [Employee No],
    u.FirstName + ' ' + u.LastName AS [Instructor],
    i.AcademicTitle AS [Title],
    c.Title AS [Course],
    s.SectionCode AS [Section],
    DATEDIFF(month, i.HireDate, CAST(SYSUTCDATETIME() AS DATE)) AS [Months of Service],
    CASE
        WHEN si.IsPrimary = 0 THEN NULL
        WHEN i.AcademicTitle = 'Teaching Assistant' THEN 'Supporting Instructor'
    ELSE 'Lead Instructor'
END AS [Responsibility]
FROM [identity].[InstructorProfiles] i
inner join [identity].Users as u
on i.UserId = u.Id
LEFT JOIN [delivery].[SectionInstructors] si
    ON si.InstructorId = i.Id
LEFT JOIN [delivery].[Sections] s
    ON s.Id = si.SectionId
LEFT JOIN [academic].[Courses] c
    ON c.Id = s.CourseId
ORDER BY
    i.HireDate ASC,
    [Instructor] ASC,
    c.Title ASC,
    s.SectionCode ASC;


-- task 11 ---------------------------------------------------------------------
SELECT * FROM [academic].[Courses]
SELECT * FROM [identity].[StudentProfiles]
SELECT * FROM [delivery].[Sections]
SELECT * FROM [identity].[Users]
SELECT * FROM [delivery].[Enrollments]

SELECT 
    SP.StudentNumber AS [Student No],
    CONCAT_WS(' ', U.FirstName, U.LastName) AS [Name],
    C.Code AS [Code],
    C.Title AS [Course],
    S.SectionCode AS [Section],
    C.PassingScore AS [Pass Mark],
    E.FinalScore AS [Score],
    E.FinalScore - C.PassingScore AS [Difference],
    CASE
        WHEN E.FinalScore IS NULL THEN 'Pending'
        WHEN E.FinalScore >= C.PassingScore THEN 'Passed'
        ELSE 'Failed'
    END AS [Result]
FROM [delivery].[Enrollments] AS E
INNER JOIN [identity].[StudentProfiles] AS SP
ON E.StudentId = SP.Id
INNER JOIN [identity].[Users] AS U
ON U.Id = SP.UserId
INNER JOIN [delivery].[Sections] AS S
ON S.Id = E.SectionId
INNER JOIN [academic].[Courses] AS C
ON S.CourseId = C.Id
WHERE C.PassingScore IS NOT NULL
ORDER BY 
    C.Title ASC,
    E.FinalScore DESC;

-- task 12 ---------------------------------------------------------------------
SELECT * FROM [academic].[Courses]
SELECT * FROM [delivery].[Sections]


SELECT
    C.Title AS Course,
    S.SectionCode AS Section,
    S.Capacity,
    COUNT(E.Id) AS [Seats Taken],
    S.Capacity - COUNT(E.Id) AS [Seats Left],
    CAST(COUNT(E.Id) * 100.0 / NULLIF(S.Capacity, 0) AS DECIMAL(10, 2)) AS [Occupancy %]
FROM [academic].[Courses] AS C
INNER JOIN [delivery].[Sections] AS S
    ON C.Id = S.CourseId
INNER JOIN [delivery].[Enrollments] AS E
    ON S.Id = E.SectionId
WHERE C.IsActive = 1
GROUP BY
    C.Id,
    C.Title,
    S.Id,
    S.SectionCode,
    S.Capacity
HAVING COUNT(E.Id) >= 20
ORDER BY
    [Occupancy %] DESC,
    S.SectionCode ASC;

-- task 13 ---------------------------------------------------------------------
SELECT
    C.Code,
    C.Title AS Course,
    COUNT(E.FinalScore) AS Graded,
    MAX(E.FinalScore) AS [Highest],
    MIN(E.FinalScore) AS [Lowest],
    CAST(AVG(E.FinalScore) AS DECIMAL(10, 2)) AS [Average],
    SUM(CASE WHEN E.FinalScore >= C.PassingScore THEN 1 ELSE 0 END) AS [Passed],
    SUM(CASE WHEN E.FinalScore < C.PassingScore THEN 1 ELSE 0 END) AS [Failed]
FROM [academic].[Courses] AS C
INNER JOIN [delivery].[Sections] AS S
ON S.CourseId = C.Id
INNER JOIN [delivery].[Enrollments] AS E
ON E.SectionId = S.Id
WHERE C.IsActive = 1 AND E.FinalScore IS NOT NULL
GROUP BY
    C.Id,
    C.Code,
    C.Title,
    C.PassingScore
HAVING 
    COUNT(E.FinalScore) >= 10
    AND AVG(E.FinalScore) >= 85
ORDER BY
    [Average] DESC,
    C.Code ASC

-- task 14 ---------------------------------------------------------------------

SELECT 
    YEAR(E.EnrolledAtUtc) AS [Year],
    MONTH(E.EnrolledAtUtc) AS [Month #],
    DATENAME(MONTH, E.EnrolledAtUtc) AS [Month],
    COUNT(E.Id) AS Enrollments,
    COUNT(DISTINCT E.StudentId) AS Students,
    COUNT(DISTINCT S.CourseId) AS Courses
FROM [delivery].[Enrollments] AS E
INNER JOIN [delivery].[Sections] AS S
ON S.Id = E.SectionId
WHERE YEAR(E.EnrolledAtUtc) = YEAR(GETUTCDATE()) 
GROUP BY 
    YEAR(E.EnrolledAtUtc) ,
    MONTH(E.EnrolledAtUtc) ,
    DATENAME(MONTH, E.EnrolledAtUtc) 
HAVING COUNT(E.Id) >= 20
ORDER BY
    [Year] ASC,
    [Month #] ASC;

-- task 15 ---------------------------------------------------------------------

SELECT 
    C.Code,
    C.Title ,
    C.Price
FROM academic.Courses  AS C
WHERE 
    C.IsActive = 1
    AND C.Price > (
        SELECT 
            AVG(C2.Price)
        FROM academic.Courses AS C2
        WHERE C2.IsActive = 1
    )
ORDER BY
    C.Price DESC,
    C.Code ASC;

-- task 16 ---------------------------------------------------------------------
WITH TopRankedLevels AS(
    SELECT  
        C.Code,C.Title,C.CreditHours,C.Price,
        DENSE_RANK() OVER (ORDER BY C.CreditHours DESC) AS LevelRank
    FROM academic.Courses AS C
    WHERE C.IsActive = 1 AND C.CreditHours IS NOT NULL
) 
SELECT 
    Code , 
    Title AS Course,
    CreditHours AS [Credit Hours],
    Price
FROM TopRankedLevels
WHERE LevelRank <= 2
ORDER BY
    [Credit Hours] DESC,
    [Price] DESC,
    [Code] ASC;

-- task 17 ---------------------------------------------------------------------
WITH RankedPrices AS (
    SELECT
        C.Code,
        C.Title,
        C.CreditHours,
        C.Price,
        DENSE_RANK() OVER (ORDER BY C.Price DESC) AS PriceRank
    FROM [academic].[Courses] AS C
    WHERE C.IsActive = 1
      AND C.Price IS NOT NULL
)
SELECT
    Code AS [Code],
    Title AS [Course],
    CreditHours AS [Credit Hours],
    Price AS [Price]
FROM RankedPrices
WHERE PriceRank = 2
ORDER BY
    [Credit Hours] DESC,
    [Course] ASC,
    [Code] ASC;

-- task 18 ---------------------------------------------------------------------

WITH RankedByDept AS (
    SELECT
        D.Name AS [Department],
        C.Code AS [Code],
        C.Title AS [Course],
        C.Price AS [Price],
        DENSE_RANK() OVER (
            PARTITION BY C.DepartmentId
            ORDER BY C.Price DESC
        ) AS PriceRankInDept
    FROM [academic].[Courses] AS C
    INNER JOIN [academic].[Departments] AS D
        ON C.DepartmentId = D.Id
    WHERE C.IsActive = 1
      AND C.Price IS NOT NULL
)
SELECT
    [Department],
    [Code],
    [Course],
    [Price]
FROM RankedByDept
WHERE PriceRankInDept = 1
ORDER BY
    [Department] ASC,
    [Course] ASC,
    [Code] ASC;



-- task 19 ---------------------------------------------------------------------


WITH CourseAverages AS (
    SELECT
        C.DepartmentId,
        C.Id AS CourseId,
        AVG(CAST(E.FinalScore AS DECIMAL(18, 4))) AS CourseAvg
    FROM [academic].[Courses] AS C
    INNER JOIN [delivery].[Sections] AS S
        ON S.CourseId = C.Id
    INNER JOIN [delivery].[Enrollments] AS E
        ON E.SectionId = S.Id
    WHERE E.FinalScore IS NOT NULL
    GROUP BY
        C.DepartmentId,
        C.Id
)
SELECT
    D.Name AS [Department],
    COUNT(CA.CourseId) AS [Graded Courses],
    CAST(AVG(CA.CourseAvg) AS DECIMAL(10, 2)) AS [Department Average]
FROM [academic].[Departments] AS D
INNER JOIN CourseAverages AS CA
    ON CA.DepartmentId = D.Id
GROUP BY
    D.Id,
    D.Name
ORDER BY
    [Department Average] DESC,
    [Department] ASC;



-- task 20 ---------------------------------------------------------------------

SET STATISTICS IO ON;
SET STATISTICS TIME ON;



-- صفوف في A وليست في B
SELECT s.Id, s.StudentNumber
FROM [identity].StudentProfiles AS s
INNER JOIN delivery.Enrollments AS e ON e.StudentId = s.Id
EXCEPT
SELECT s.Id, s.StudentNumber
FROM [identity].StudentProfiles AS s
WHERE EXISTS (SELECT 1 FROM delivery.Enrollments AS e WHERE e.StudentId = s.Id);

-- صفوف في B وليست في A
SELECT s.Id, s.StudentNumber
FROM [identity].StudentProfiles AS s
WHERE EXISTS (SELECT 1 FROM delivery.Enrollments AS e WHERE e.StudentId = s.Id)
EXCEPT
SELECT s.Id, s.StudentNumber
FROM [identity].StudentProfiles AS s
INNER JOIN delivery.Enrollments AS e ON e.StudentId = s.Id;