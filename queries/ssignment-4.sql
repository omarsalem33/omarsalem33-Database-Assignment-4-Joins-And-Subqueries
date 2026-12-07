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
	
