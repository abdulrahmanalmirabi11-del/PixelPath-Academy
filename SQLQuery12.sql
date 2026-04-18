INSERT INTO Users (FullName, Email, Password, Role)
SELECT FullName, Email, 'Pixel123!', 'instructor'
FROM Instructors
WHERE Email NOT IN (SELECT Email FROM Users);