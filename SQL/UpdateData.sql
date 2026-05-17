SELECT * FROM [dbo].[Borrowings];
SELECT * FROM [dbo].[Members];

UPDATE [dbo].[Borrowings]
	SET [ReturnDate] = '2025-02-01'
	WHERE [MemberID] = 4;

UPDATE [dbo].[Members]
	SET [Phone] = N'+306973094835'
	WHERE [Email] = N'pivasan9@gmail.com';

SELECT * FROM [dbo].[Borrowings];
SELECT * FROM [dbo].[Members];