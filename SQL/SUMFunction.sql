SELECT * FROM [dbo].[Borrowings];

-- sums up the book ids' that are equal to 25561266
SELECT SUM([BookID]) AS IDSum FROM [dbo].[Borrowings]
	WHERE [BookID] = 25561266;

-- Show the amount a book was borrowed
SELECT [BookID], COUNT(*) AS TotalBorrows
FROM [dbo].[Borrowings] GROUP BY [BookID];

-- show how much in total of days the members were late on their due dates
SELECT [MemberID], SUM(DATEDIFF(day, DueDate, ReturnDate)) AS TotalLateDays
FROM [dbo].[Borrowings]
WHERE [ReturnDate] > [DueDate]
GROUP BY [MemberID];

-- Shows the total amount of borrowed books
SELECT COUNT(*) AS TotalBorrowings
FROM [dbo].[Borrowings];