USE Academy
GO

-- Task 1
SELECT t.Name AS TeacherName , g.Name AS GroupName FROM Teachers t , Groups g ;

-- Task 2
SELECT Name FROM Faculties
WHERE Financing < (
	SELECT MAX ( Financing ) FROM Departments
	WHERE Departments.FacultyId = Faculties.Id
);

-- Task 3
SELECT ( SELECT Name + ' ' + Surname FROM Curators WHERE Id = GroupsCurators.CuratorId )
AS CuratorName ,
( SELECT Name FROM Groups WHERE Id = GroupsCurators.GroupId ) 
AS GroupName FROM GroupsCurators ; 

-- Task 4
SELECT Name + ' ' + Surname
FROM Teachers
WHERE Id IN ( SELECT TeacherId FROM Lectures
	WHERE Id IN (
		SELECT LectureId
		FROM GroupsLectures
		WHERE GroupId = (
			SELECT Id
			FROM Groups
			WHERE Name = 'P107'
		)
	)
) ;

-- Task 5
SELECT t.Name + ' ' + t.Surname AS TeacherName , (
		SELECT f.Name FROM Faculties f
		WHERE f.Id IN (
			SELECT d.FacultyId FROM Departments d
			WHERE d.Id IN (
				SELECT g.DepartmentId FROM Groups g
				WHERE g.Id IN (
					SELECT gl.GroupId FROM GroupsLectures gl
					WHERE gl.LectureId IN (
						SELECT l.Id	FROM Lectures l
						WHERE l.TeacherId = t.Id
					)
				)
			)
		)
	)
)
AS FacultyName
FROM Teachers t;

-- Task 6
SELECT d.Name AS DepartmentName, g.Name AS GroupName
FROM Departments d, Groups g
WHERE g.DepartmentId = d.Id;

-- Task 7
SELECT Name FROM Subjects
WHERE Id IN (
	SELECT SubjectId FROM Lectures
	WHERE TeacherId = (
		SELECT Id FROM Teachers
		WHERE Name = 'Samantha'	AND Surname = 'Adams'
	)
);

-- Task 8
SELECT Name
FROM Departments
WHERE Id IN (
	SELECT DepartmentId FROM Groups
	WHERE Id IN (
		SELECT GroupId FROM GroupsLectures
		WHERE LectureId IN (
			SELECT Id FROM Lectures
			WHERE SubjectId = (
				SELECT Id FROM Subjects
				WHERE Name = 'Database Theory'
			)
		)
	)
);

-- Task 9
SELECT Name
FROM Groups
WHERE DepartmentId IN (
	SELECT Id
	FROM Departments
	WHERE FacultyId = (
		SELECT Id
		FROM Faculties
		WHERE Name = 'Computer Science'
	)
);

-- Task 10
SELECT g.Name AS GroupName , ( SELECT Name FROM Faculties WHERE Id = ( SELECT FacultyId FROM Departments WHERE Id = g.DepartmentId ) )
AS FacultyName
FROM Groups g
WHERE g.Year = 5;

-- Task 11
SELECT ( SELECT Name + ' ' + Surname FROM Teachers WHERE Id = ( SELECT TeacherId FROM Lectures WHERE Id = gl.LectureId ) ) 
	AS TeacherName ,
	( SELECT Name FROM Subjects WHERE Id = ( SELECT SubjectId FROM Lectures WHERE Id = gl.LectureId ) )
	AS SubjectName , 
	( SELECT Name FROM Groups	WHERE Id = gl.GroupId ) AS GroupName FROM GroupsLectures gl WHERE gl.LectureId IN ( SELECT Id FROM Lectures WHERE LectureRoom = 'B103' );
