-- Student Management Database
-- AI-assisted portfolio demo inspired by Tamheer training

CREATE DATABASE StudentDB;
GO

USE StudentDB;
GO

-- Create Students Table
CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Major NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) UNIQUE,
    CreatedAt DATETIME2 DEFAULT SYSDATETIME()
);
GO

-- Insert Sample Data
INSERT INTO Students (FullName, Major, Email)
VALUES
('Sample Student 1', 'Computer Science', 'student1@example.com'),
('Sample Student 2', 'Information Technology', 'student2@example.com');
GO

-- Retrieve All Students
SELECT * FROM Students;
GO

-- Stored Procedure: Get All Students
CREATE PROCEDURE GetAllStudents
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM Students;
END;
GO

-- Stored Procedure: Add Student
CREATE PROCEDURE AddStudent
    @FullName NVARCHAR(100),
    @Major NVARCHAR(100),
    @Email NVARCHAR(150)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Students (FullName, Major, Email)
    VALUES (@FullName, @Major, @Email);
END;
GO

-- Stored Procedure: Search Students
CREATE PROCEDURE SearchStudents
    @Keyword NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT * FROM Students
    WHERE FullName LIKE '%' + @Keyword + '%'
       OR Major LIKE '%' + @Keyword + '%';
END;
GO

-- Stored Procedure: Update Student
CREATE PROCEDURE UpdateStudent
    @StudentID INT,
    @FullName NVARCHAR(100),
    @Major NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE Students
    SET FullName = @FullName,
        Major = @Major
    WHERE StudentID = @StudentID;
END;
GO

-- Stored Procedure: Delete Student
CREATE PROCEDURE DeleteStudent
    @StudentID INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM Students
    WHERE StudentID = @StudentID;
END;
GO

-- Test Queries
EXEC GetAllStudents;
EXEC SearchStudents @Keyword = 'Computer';
GO
