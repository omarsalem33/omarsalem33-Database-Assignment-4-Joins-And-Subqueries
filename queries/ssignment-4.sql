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
	
