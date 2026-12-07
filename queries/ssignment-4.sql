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
ORDER BY S.StudentNumber ASC 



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
ORDER BY C.Title ASC, C.CreditHours ASC