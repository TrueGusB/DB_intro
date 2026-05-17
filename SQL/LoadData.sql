USE [LibraryDB]
GO

DELETE FROM [dbo].[Borrowings];
DELETE FROM [dbo].[Books];
DELETE FROM [dbo].[Members];
DELETE FROM [dbo].[Categories];
GO

SET IDENTITY_INSERT [dbo].[Categories] ON
GO
INSERT INTO [dbo].[Categories] ([Id], [Name], [Description]) VALUES (1, N'Fantasy', N'A category of speculative fiction defined by the use of magic, supernatural elements, or entirely imaginary worlds');
GO
INSERT INTO [dbo].[Categories] ([Id], [Name], [Description]) VALUES (2, N'Action', N'A storytelling style that emphasizes thrilling physical feats, high-energy combat, and continuous motion');
GO
INSERT INTO [dbo].[Categories] ([Id], [Name], [Description]) VALUES (3, N'Horror', N'Designed to evoke fear, dread, and suspense in the audience');
GO
INSERT INTO [dbo].[Categories] ([Id], [Name], [Description]) VALUES (4, N'Comedy', N'A category of storytelling designed to stimulate humor, amuse the audience, and provoke laughter');
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO

SET IDENTITY_INSERT [dbo].[Members] ON
GO
INSERT INTO [dbo].[Members] ([Id], [FirstName], [LastName], [Email], [Phone], [RegistrationDate]) VALUES (1, N'Gus', N'Bezsonov', N'pivasan9@gmail.com', N'+306975618606', '2026-05-17');
GO
INSERT INTO [dbo].[Members] ([Id], [FirstName], [LastName], [Email], [Phone], [RegistrationDate]) VALUES (2, N'Alex', N'White', N'alexw56@gmail.com', N'+306932451646', '2026-04-23');
GO
INSERT INTO [dbo].[Members] ([Id], [FirstName], [LastName], [Email], [Phone], [RegistrationDate]) VALUES (3, N'Rebecca', N'Athon', N'rebeccaanderson252@gmail.com', N'+306935258636', '2026-05-15');
GO
INSERT INTO [dbo].[Members] ([Id], [FirstName], [LastName], [Email], [Phone], [RegistrationDate]) VALUES (4, N'George', N'Brinston', N'anonplus@gmail.com', N'+306675616666', '2025-01-01');
GO
SET IDENTITY_INSERT [dbo].[Members] OFF
GO

INSERT INTO [dbo].[Books] ([ISBN], [Title], [Author], [PublishDate], [CategoryID]) VALUES (14141165, N'Harry Potter and the Philosopher''s Stone', N'J.K. Rowling', 1997, 1);
GO
INSERT INTO [dbo].[Books] ([ISBN], [Title], [Author], [PublishDate], [CategoryID]) VALUES (25561266, N'IT', N'Stephen King', 1986, 3);
GO
INSERT INTO [dbo].[Books] ([ISBN], [Title], [Author], [PublishDate], [CategoryID]) VALUES (12155266, N'The Law of Innocence', N'Mickey Haller', 2020, 2);
GO
INSERT INTO [dbo].[Books] ([ISBN], [Title], [Author], [PublishDate], [CategoryID]) VALUES (87339057, N'Me Talk Pretty One Day', N'David Sedaris', 2000, 4);
GO

SET IDENTITY_INSERT [dbo].[Borrowings] ON
GO
INSERT INTO [dbo].[Borrowings] ([BorrowingID], [MemberID], [BookID], [BorrowDate], [DueDate], [ReturnDate]) VALUES (1, 3, 25561266, '2026-05-16', '2026-05-30', NULL);
GO
INSERT INTO [dbo].[Borrowings] ([BorrowingID], [MemberID], [BookID], [BorrowDate], [DueDate], [ReturnDate]) VALUES (2, 1, 14141165, '2026-05-17', '2026-06-01', NULL);
GO
INSERT INTO [dbo].[Borrowings] ([BorrowingID], [MemberID], [BookID], [BorrowDate], [DueDate], [ReturnDate]) VALUES (3, 2, 87339057, '2026-04-23', '2026-05-15', '2026-05-16');
GO
INSERT INTO [dbo].[Borrowings] ([BorrowingID], [MemberID], [BookID], [BorrowDate], [DueDate], [ReturnDate]) VALUES (4, 4, 25561266, '2025-01-01', '2025-02-01', '2025-01-30');
GO
SET IDENTITY_INSERT [dbo].[Borrowings] OFF