USE [Academy]
GO
/****** Object:  Table [dbo].[Curators]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Curators](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](max) NOT NULL,
	[Surname] [nvarchar](max) NOT NULL,
 CONSTRAINT [PK_Curators_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Departments]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Departments](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Financing] [money] NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[FacultyId] [int] NOT NULL,
 CONSTRAINT [PK_Departments_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Faculties]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Faculties](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Financing] [money] NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Faculties_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Groups]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Groups](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](10) NOT NULL,
	[Year] [int] NOT NULL,
	[DepartmentId] [int] NOT NULL,
 CONSTRAINT [PK_Groups_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GroupsCurators]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GroupsCurators](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[CuratorId] [int] NOT NULL,
	[GroupId] [int] NOT NULL,
 CONSTRAINT [PK_GroupsCurators_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GroupsLectures]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GroupsLectures](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[GroupId] [int] NOT NULL,
	[LectureId] [int] NOT NULL,
 CONSTRAINT [PK_GroupsLectures_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Lectures]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Lectures](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[LectureRoom] [nvarchar](max) NOT NULL,
	[SubjectId] [int] NOT NULL,
	[TeacherId] [int] NOT NULL,
 CONSTRAINT [PK_Lectures_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Subjects]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Subjects](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Subjects_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Teachers]    Script Date: 04.09.2026 21:51:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Teachers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](max) NOT NULL,
	[Surname] [nvarchar](max) NOT NULL,
	[Salary] [money] NOT NULL,
 CONSTRAINT [PK_Teachers_Id] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Curators] ON 
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (1, N' Yusuf ', N' Bagirov ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (2, N' Amil ', N' Eyvazli ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (3, N' Cavid ', N' Ibadzade ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (4, N' Nicat ', N' Nebizade ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (5, N' Yusuf ', N' Bagirov ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (6, N' Amil ', N' Eyvazli ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (7, N' Cavid ', N' Ibadzade ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (8, N' Nicat ', N' Nebizade ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (9, N' Yusuf ', N' Bagirov ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (10, N' Amil ', N' Eyvazli ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (11, N' Cavid ', N' Ibadzade ')
GO
INSERT [dbo].[Curators] ([Id], [Name], [Surname]) VALUES (12, N' Nicat ', N' Nebizade ')
GO
SET IDENTITY_INSERT [dbo].[Curators] OFF
GO
SET IDENTITY_INSERT [dbo].[Departments] ON 
GO
INSERT [dbo].[Departments] ([Id], [Financing], [Name], [FacultyId]) VALUES (1, 600000.0000, N' Database Department ', 1)
GO
INSERT [dbo].[Departments] ([Id], [Financing], [Name], [FacultyId]) VALUES (2, 250000.0000, N' Programming Department ', 1)
GO
INSERT [dbo].[Departments] ([Id], [Financing], [Name], [FacultyId]) VALUES (3, 150000.0000, N' Mathematics Department ', 2)
GO
INSERT [dbo].[Departments] ([Id], [Financing], [Name], [FacultyId]) VALUES (4, 100000.0000, N' Physics Department ', 3)
GO
SET IDENTITY_INSERT [dbo].[Departments] OFF
GO
SET IDENTITY_INSERT [dbo].[Faculties] ON 
GO
INSERT [dbo].[Faculties] ([Id], [Financing], [Name]) VALUES (1, 500000.0000, N' Computer Science ')
GO
INSERT [dbo].[Faculties] ([Id], [Financing], [Name]) VALUES (2, 300000.0000, N' Mathematics ')
GO
INSERT [dbo].[Faculties] ([Id], [Financing], [Name]) VALUES (3, 200000.0000, N' Physics ')
GO
SET IDENTITY_INSERT [dbo].[Faculties] OFF
GO
SET IDENTITY_INSERT [dbo].[Groups] ON 
GO
INSERT [dbo].[Groups] ([Id], [Name], [Year], [DepartmentId]) VALUES (1, N' P107 ', 1, 1)
GO
INSERT [dbo].[Groups] ([Id], [Name], [Year], [DepartmentId]) VALUES (2, N' P108 ', 1, 1)
GO
INSERT [dbo].[Groups] ([Id], [Name], [Year], [DepartmentId]) VALUES (3, N' P207 ', 2, 1)
GO
INSERT [dbo].[Groups] ([Id], [Name], [Year], [DepartmentId]) VALUES (4, N' P308 ', 3, 2)
GO
INSERT [dbo].[Groups] ([Id], [Name], [Year], [DepartmentId]) VALUES (5, N' P501 ', 5, 1)
GO
INSERT [dbo].[Groups] ([Id], [Name], [Year], [DepartmentId]) VALUES (6, N' M501 ', 5, 3)
GO
SET IDENTITY_INSERT [dbo].[Groups] OFF
GO
SET IDENTITY_INSERT [dbo].[GroupsCurators] ON 
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (1, 1, 1)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (2, 2, 2)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (3, 3, 3)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (4, 4, 4)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (5, 1, 5)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (6, 2, 6)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (7, 1, 1)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (8, 2, 2)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (9, 3, 3)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (10, 4, 4)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (11, 1, 5)
GO
INSERT [dbo].[GroupsCurators] ([Id], [CuratorId], [GroupId]) VALUES (12, 2, 6)
GO
SET IDENTITY_INSERT [dbo].[GroupsCurators] OFF
GO
SET IDENTITY_INSERT [dbo].[GroupsLectures] ON 
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (1, 1, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (2, 1, 2)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (3, 2, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (4, 2, 3)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (5, 3, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (6, 3, 5)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (7, 4, 4)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (8, 5, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (9, 5, 5)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (10, 6, 3)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (11, 1, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (12, 1, 2)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (13, 2, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (14, 2, 3)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (15, 3, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (16, 3, 5)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (17, 4, 4)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (18, 5, 1)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (19, 5, 5)
GO
INSERT [dbo].[GroupsLectures] ([Id], [GroupId], [LectureId]) VALUES (20, 6, 3)
GO
SET IDENTITY_INSERT [dbo].[GroupsLectures] OFF
GO
SET IDENTITY_INSERT [dbo].[Lectures] ON 
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (1, N' B103 ', 1, 1)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (2, N' A101 ', 2, 2)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (3, N' B103 ', 3, 3)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (4, N' C202 ', 4, 4)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (5, N' B103 ', 5, 5)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (6, N' A101 ', 1, 1)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (7, N' B103 ', 1, 1)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (8, N' A101 ', 2, 2)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (9, N' B103 ', 3, 3)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (10, N' C202 ', 4, 4)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (11, N' B103 ', 5, 5)
GO
INSERT [dbo].[Lectures] ([Id], [LectureRoom], [SubjectId], [TeacherId]) VALUES (12, N' A101 ', 1, 1)
GO
SET IDENTITY_INSERT [dbo].[Lectures] OFF
GO
SET IDENTITY_INSERT [dbo].[Subjects] ON 
GO
INSERT [dbo].[Subjects] ([Id], [Name]) VALUES (5, N' Algorithms ')
GO
INSERT [dbo].[Subjects] ([Id], [Name]) VALUES (1, N' Database Theory ')
GO
INSERT [dbo].[Subjects] ([Id], [Name]) VALUES (3, N' Mathematics ')
GO
INSERT [dbo].[Subjects] ([Id], [Name]) VALUES (4, N' Physics ')
GO
INSERT [dbo].[Subjects] ([Id], [Name]) VALUES (2, N' Programming ')
GO
SET IDENTITY_INSERT [dbo].[Subjects] OFF
GO
SET IDENTITY_INSERT [dbo].[Teachers] ON 
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (1, N' Yusuf ', N' Bagirov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (2, N' ILham ', N' Namazov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (3, N' Fatime  ', N' Abdullahsoy ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (4, N' Kamran ', N' Kerimzade ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (5, N' Senan ', N' Kerimov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (6, N' Yusuf ', N' Bagirov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (7, N' ILham ', N' Namazov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (8, N' Fatime  ', N' Abdullahsoy ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (9, N' Kamran ', N' Kerimzade ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (10, N' Senan ', N' Kerimov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (11, N' Yusuf ', N' Bagirov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (12, N' ILham ', N' Namazov ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (13, N' Fatime  ', N' Abdullahsoy ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (14, N' Kamran ', N' Kerimzade ', 3500.0000)
GO
INSERT [dbo].[Teachers] ([Id], [Name], [Surname], [Salary]) VALUES (15, N' Senan ', N' Kerimov ', 3500.0000)
GO
SET IDENTITY_INSERT [dbo].[Teachers] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Departments_Name]    Script Date: 04.09.2026 21:51:40 ******/
ALTER TABLE [dbo].[Departments] ADD  CONSTRAINT [UQ_Departments_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Faculties_Name]    Script Date: 04.09.2026 21:51:40 ******/
ALTER TABLE [dbo].[Faculties] ADD  CONSTRAINT [UQ_Faculties_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Groups_Name]    Script Date: 04.09.2026 21:51:40 ******/
ALTER TABLE [dbo].[Groups] ADD  CONSTRAINT [UQ_Groups_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Subjects_Name]    Script Date: 04.09.2026 21:51:40 ******/
ALTER TABLE [dbo].[Subjects] ADD  CONSTRAINT [UQ_Subjects_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Departments] ADD  DEFAULT ((0)) FOR [Financing]
GO
ALTER TABLE [dbo].[Faculties] ADD  DEFAULT ((0)) FOR [Financing]
GO
ALTER TABLE [dbo].[Departments]  WITH CHECK ADD  CONSTRAINT [FK_Departments_Faculties] FOREIGN KEY([FacultyId])
REFERENCES [dbo].[Faculties] ([Id])
GO
ALTER TABLE [dbo].[Departments] CHECK CONSTRAINT [FK_Departments_Faculties]
GO
ALTER TABLE [dbo].[Groups]  WITH CHECK ADD  CONSTRAINT [FK_Groups_Departments] FOREIGN KEY([DepartmentId])
REFERENCES [dbo].[Departments] ([Id])
GO
ALTER TABLE [dbo].[Groups] CHECK CONSTRAINT [FK_Groups_Departments]
GO
ALTER TABLE [dbo].[GroupsCurators]  WITH CHECK ADD  CONSTRAINT [FK_GroupsCurators_Curators] FOREIGN KEY([CuratorId])
REFERENCES [dbo].[Curators] ([Id])
GO
ALTER TABLE [dbo].[GroupsCurators] CHECK CONSTRAINT [FK_GroupsCurators_Curators]
GO
ALTER TABLE [dbo].[GroupsCurators]  WITH CHECK ADD  CONSTRAINT [FK_GroupsCurators_Groups] FOREIGN KEY([GroupId])
REFERENCES [dbo].[Groups] ([Id])
GO
ALTER TABLE [dbo].[GroupsCurators] CHECK CONSTRAINT [FK_GroupsCurators_Groups]
GO
ALTER TABLE [dbo].[GroupsLectures]  WITH CHECK ADD  CONSTRAINT [FK_GroupsLectures_Groups] FOREIGN KEY([GroupId])
REFERENCES [dbo].[Groups] ([Id])
GO
ALTER TABLE [dbo].[GroupsLectures] CHECK CONSTRAINT [FK_GroupsLectures_Groups]
GO
ALTER TABLE [dbo].[GroupsLectures]  WITH CHECK ADD  CONSTRAINT [FK_GroupsLectures_Lectures] FOREIGN KEY([LectureId])
REFERENCES [dbo].[Lectures] ([Id])
GO
ALTER TABLE [dbo].[GroupsLectures] CHECK CONSTRAINT [FK_GroupsLectures_Lectures]
GO
ALTER TABLE [dbo].[Lectures]  WITH CHECK ADD  CONSTRAINT [FK_Lectures_Subjects] FOREIGN KEY([SubjectId])
REFERENCES [dbo].[Subjects] ([Id])
GO
ALTER TABLE [dbo].[Lectures] CHECK CONSTRAINT [FK_Lectures_Subjects]
GO
ALTER TABLE [dbo].[Lectures]  WITH CHECK ADD  CONSTRAINT [FK_Lectures_Teachers] FOREIGN KEY([TeacherId])
REFERENCES [dbo].[Teachers] ([Id])
GO
ALTER TABLE [dbo].[Lectures] CHECK CONSTRAINT [FK_Lectures_Teachers]
GO
ALTER TABLE [dbo].[Departments]  WITH CHECK ADD  CONSTRAINT [CK_Departments_Financing] CHECK  (([Financing]>=(0)))
GO
ALTER TABLE [dbo].[Departments] CHECK CONSTRAINT [CK_Departments_Financing]
GO
ALTER TABLE [dbo].[Faculties]  WITH CHECK ADD  CONSTRAINT [CK_Faculties_Financing] CHECK  (([Financing]>=(0)))
GO
ALTER TABLE [dbo].[Faculties] CHECK CONSTRAINT [CK_Faculties_Financing]
GO
ALTER TABLE [dbo].[Groups]  WITH CHECK ADD  CONSTRAINT [CK_Groups_Year] CHECK  (([Year]>=(1) AND [Year]<=(5)))
GO
ALTER TABLE [dbo].[Groups] CHECK CONSTRAINT [CK_Groups_Year]
GO
ALTER TABLE [dbo].[Teachers]  WITH CHECK ADD  CONSTRAINT [CK_Teachers_Salary] CHECK  (([Salary]>(0)))
GO
ALTER TABLE [dbo].[Teachers] CHECK CONSTRAINT [CK_Teachers_Salary]
GO
