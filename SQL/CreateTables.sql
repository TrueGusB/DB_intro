-- We will set FOREIGN KEYS in diagram option
-- Create table for books' genre
CREATE TABLE Categories (
	Id INT NOT NULL PRIMARY KEY,
	Name NVARCHAR(255),
	Description NVARCHAR(255)
)

-- Create books table
CREATE TABLE Books (
	ISBN INT PRIMARY KEY,
	Title NVARCHAR(255),
	Author NVARCHAR(255),
	-- SSMS does not support YEAR data type therefore we will use small integer
	PublishDate SMALLINT,
	CategoryID INT
)

-- Create table to track which book was borrowed by whom
CREATE TABLE Borrowings (
	MemberID INT,
	BookID INT,
	BorrowDate DATE,
	DueDate DATE,
	ReturnDate DATE
)

-- Create members table
CREATE TABLE Members (
	Id INT NOT NULL PRIMARY KEY,
	FirstName NVARCHAR(255),
	LastName NVARCHAR(255),
	Email NVARCHAR(255),
	Phone NVARCHAR(255),
	RegistrationDate DATE
)