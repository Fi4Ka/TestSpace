IF DB_ID(N'Test') IS NULL
BEGIN
    CREATE DATABASE [Test];
END
GO
USE [Test];
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[__EFMigrationsHistory](
	[MigrationId] [nvarchar](150) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[ProductVersion] [nvarchar](32) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED 
(
	[MigrationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Answers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[QuestionId] [int] NOT NULL,
	[Text] [nvarchar](250) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[IsCorrect] [bit] NOT NULL,
 CONSTRAINT [PK_Answers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoleClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[RoleId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[ClaimType] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[ClaimValue] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
 CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoles](
	[Id] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Name] [nvarchar](256) COLLATE Cyrillic_General_CI_AS NULL,
	[NormalizedName] [nvarchar](256) COLLATE Cyrillic_General_CI_AS NULL,
	[ConcurrencyStamp] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
 CONSTRAINT [PK_AspNetRoles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[ClaimType] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[ClaimValue] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
 CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserLogins](
	[LoginProvider] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[ProviderKey] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[ProviderDisplayName] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[UserId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY CLUSTERED 
(
	[LoginProvider] ASC,
	[ProviderKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserRoles](
	[UserId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[RoleId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUsers](
	[Id] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Name] [nvarchar](20) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Surname] [nvarchar](20) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[UserName] [nvarchar](256) COLLATE Cyrillic_General_CI_AS NULL,
	[NormalizedUserName] [nvarchar](256) COLLATE Cyrillic_General_CI_AS NULL,
	[Email] [nvarchar](256) COLLATE Cyrillic_General_CI_AS NULL,
	[NormalizedEmail] [nvarchar](256) COLLATE Cyrillic_General_CI_AS NULL,
	[EmailConfirmed] [bit] NOT NULL,
	[PasswordHash] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[SecurityStamp] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[ConcurrencyStamp] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[PhoneNumber] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[PhoneNumberConfirmed] [bit] NOT NULL,
	[TwoFactorEnabled] [bit] NOT NULL,
	[LockoutEnd] [datetimeoffset](7) NULL,
	[LockoutEnabled] [bit] NOT NULL,
	[AccessFailedCount] [int] NOT NULL,
 CONSTRAINT [PK_AspNetUsers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserTokens](
	[UserId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[LoginProvider] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Name] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Value] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
 CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[LoginProvider] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DeviceCodes](
	[UserCode] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[DeviceCode] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[SubjectId] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NULL,
	[SessionId] [nvarchar](100) COLLATE Cyrillic_General_CI_AS NULL,
	[ClientId] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Description] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NULL,
	[CreationTime] [datetime2](7) NOT NULL,
	[Expiration] [datetime2](7) NOT NULL,
	[Data] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK_DeviceCodes] PRIMARY KEY CLUSTERED 
(
	[UserCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Keys](
	[Id] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Version] [int] NOT NULL,
	[Created] [datetime2](7) NOT NULL,
	[Use] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NULL,
	[Algorithm] [nvarchar](100) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[IsX509Certificate] [bit] NOT NULL,
	[DataProtected] [bit] NOT NULL,
	[Data] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK_Keys] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PersistedGrants](
	[Key] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Type] [nvarchar](50) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[SubjectId] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NULL,
	[SessionId] [nvarchar](100) COLLATE Cyrillic_General_CI_AS NULL,
	[ClientId] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Description] [nvarchar](200) COLLATE Cyrillic_General_CI_AS NULL,
	[CreationTime] [datetime2](7) NOT NULL,
	[Expiration] [datetime2](7) NULL,
	[ConsumedTime] [datetime2](7) NULL,
	[Data] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK_PersistedGrants] PRIMARY KEY CLUSTERED 
(
	[Key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Questions](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TestId] [int] NOT NULL,
	[Text] [nvarchar](1000) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[ImagePath] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[CodeSnippet] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
 CONSTRAINT [PK_Questions] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TestResults](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](450) COLLATE Cyrillic_General_CI_AS NULL,
	[StartedAt] [datetime2](7) NOT NULL,
	[FinishedAt] [datetime2](7) NOT NULL,
	[TestScore] [float] NOT NULL,
	[TestId] [int] NULL,
	[QuestionSnapshots] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NULL,
	[TestSnapshot] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NOT NULL,
 CONSTRAINT [PK_TestResults] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tests](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Description] [nvarchar](500) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[Duration] [time](7) NOT NULL,
	[CreationDate] [datetime2](7) NOT NULL,
	[UserNameCreate] [nvarchar](max) COLLATE Cyrillic_General_CI_AS NOT NULL,
	[IsPublished] [bit] NOT NULL,
 CONSTRAINT [PK_Tests] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20230614075048_InitialMigration', N'7.0.7')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20230629095507_Up test data', N'7.0.7')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20230630155411_Add code snippet', N'7.0.7')
GO
SET IDENTITY_INSERT [dbo].[Answers] ON 

GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (1, 1, N'Common language runtime', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (2, 1, N'Exception handling mechanism', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (3, 1, N'Memory release mechanism', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (4, 1, N'Code containing a set of instructions', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (5, 2, N'Abstract from the database and work with data regardless of storage', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (6, 2, N'Create applications regardless of which OS the code will run on', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (7, 2, N'Use the latest versions of C# and Visual Studio', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (8, 3, N'Reference, value, primitive', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (9, 3, N'CustomTypes, reference, value', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (10, 3, N'Value, reference', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (11, 3, N'String, Object, Double, Int32, Int64', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (12, 4, N'Value types are more used in code than reference types', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (13, 4, N'Almost nothing, since reference types still refer to value types', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (14, 4, N'Value types significantly outnumber reference types in terms of memory footprint', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (15, 4, N'Reference types reside on the managed heap, value on the stack', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (16, 4, N'For reference types, space is allocated on the hard disk, for significant types - in RAM', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (17, 5, N'Yes, it''s a reference type, and like all reference types, it can be passed by reference.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (18, 5, N'It depends on Visual Studio settings', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (19, 5, N'No, strings are immutable, their value cannot be changed after creation', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (20, 6, N'StringBuilder has less "weight"', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (21, 6, N'StringBuilder is a deprecated type that has to be supported because older applications still exist.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (22, 6, N'Which StringBuilder? This type doesn''t exist at all.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (23, 6, N'When the String type is changed, a new string is always created, when the StringBuilder is changed, the current string is changed.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (24, 7, N'Using a special JSON format', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (25, 7, N'Using Method Parameters', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (26, 7, N'With the help of a teammate', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (27, 7, N'Using EntityFramework', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (28, 8, N'These are any arguments (all arguments have their own name).', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (29, 8, N'These are the options that use the reserved names.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (30, 8, N'These are the arguments whose names we force when creating an object.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (31, 9, N'Because it was necessary to somehow distinguish between languages like C and C#.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (32, 9, N'Because in C# we operate on objects.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (33, 9, N'Because the C# language allows us to navigate the code more.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (34, 9, N'Because it is very similar to C++, and C++ is an object-oriented language.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (35, 10, N'Everything is simple here, one language is used to write the Backend, the second - for the Frontend, this is the main difference.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (36, 10, N'C# is an object-oriented language, JavaScript is not.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (37, 10, N'There are no differences, these are languages from different companies.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (38, 10, N'C# applications can be compiled on Linux, JavaScript cannot.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (39, 11, N'There is a special mechanism for this, (GC) which is responsible for garbage collection.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (40, 11, N'We must constantly remember that unused objects must be deleted.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (41, 11, N'It is necessary to use the Using directive more often.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (42, 12, N'Struct is an obsolete type that cannot be used, every time we create a Struct we must mark it with the Obsolete attribute.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (43, 12, N'Struct is a value type and Class is a reference type.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (44, 12, N'Struct is the same as Class, only serves to denote small classes.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (45, 12, N'Struct is generally from JavaScript and has nothing to do with C#.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (46, 13, N'Serves to generate random values.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (47, 13, N'This marks the main Class, and serves to be able to use previously defined methods.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (48, 13, N'This is a generic mechanism that allows you to substitute any type in a method or class, thereby avoiding the use of boxing and unboxing.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (49, 13, N'It''s just "syntactic sugar" that serves to make it easier to write code.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (50, 14, N'This is code that we didn''t write, so we can''t control it.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (51, 14, N'This is a code in which we absolutely do not understand what is happening, so we cannot influence it.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (52, 14, N'Code that doesn''t run in the CLR.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (53, 14, N'Code uploaded on GitHub.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (54, 15, N'Yes.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (55, 15, N'No.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (56, 15, N'We can, if the class has at least one non-static method.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (57, 15, N'No, only if you do not enable this option in the Visual Studio settings.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (58, 16, N'Private, public, private protected, protected, internal, protected internal', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (59, 16, N'Private, public, public protected, protected, internal, public internal', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (60, 16, N'Private, public, public protected, protected, internal, public internal, private internal', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (61, 17, N'Such class components are available only in its assembly.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (62, 17, N'Such class components are accessible from anywhere in its class or in derived classes.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (63, 17, N'Such class components are available to all team members.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (64, 17, N'Nobody, this is a protected class, and serves to work only inside this class.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (65, 18, N'Interface allows us to implement loose coupling', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (66, 18, N'As such, there is no advantage, Interface came to replace Abstract classes', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (67, 18, N'Interface should only be used when we need multiple inheritance', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (68, 19, N'No, it can only define', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (69, 19, N'It can if they are marked as virtual', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (70, 19, N'It can if we use a new version of the C# language', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (71, 20, N'Yes, if they are marked as virtual', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (72, 20, N'No, only methods are described in Interface', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (73, 20, N'Yes', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (74, 21, N'It is an open source ORM framework for ADO.NET that is part of the .NET Framework.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (75, 21, N'This is a technology that allows us to use C# types', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (76, 21, N'This is what IL code is generated with.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (77, 21, N'This is the last thing I will use in my application.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (78, 22, N'Often used in opening a database connection session, opening a file open thread.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (79, 22, N'Used to connect relational databases', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (80, 22, N'Used to connect non-relational databases', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (81, 22, N'Used to debug an application', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (82, 23, N'This is developer’s nickname ( Jason Statham )', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (83, 23, N'Text exchange data format based on JavaScript.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (84, 23, N'Text-based data exchange format based on XML.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (85, 23, N'This is an extension that allows the use of JavaScript in the application.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (86, 24, N'All you need to do is write array.ForEach( x => x…..)', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (87, 24, N'We need to make sure our collection implements the IEnumerable interface.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (88, 24, N'Our collection needs to be sorted', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (89, 24, N'We need to make sure our collection implements the IEnumerable interface and only has primitive types.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (90, 25, N'PUT method adds a child resource under resources collection, when POST modifies a single resource being a part of existing resource collection.', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (91, 25, N'No, that''s incorrect. PUT and POST methods can be used to create new resources and modify existing resources, regardless of whether they are children of a resource collection or not.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (92, 25, N'Yes, that''s correct, but not completely. The PUT method is used to create or update a resource within a resource collection, while the POST method is used to create a new resource within a collection. PUT can also update an existing resource.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (93, 25, N'No, that''s incorrect. PUT and POST methods can be used to create new resources and modify existing resources, regardless of whether they are children of a resource collection or not.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (94, 26, N'1', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (95, 26, N'2', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (96, 26, N'3', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (97, 26, N'4', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (98, 26, N'5', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (99, 27, N'Transport layer', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (100, 27, N'Session layer', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (101, 27, N'Presentation layer', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (102, 27, N'Transport Layer', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (103, 28, N'Abstraction', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (104, 28, N'Polymorphism', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (105, 28, N'Encapsulation', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (106, 28, N'Inheritance', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (107, 29, N'Provide loose coupling', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (108, 29, N'Provide high cohesion', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (109, 29, N'Injecting unmanaged code', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (110, 29, N'Injecting dependent file structures.', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (111, 30, N'Linked list', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (112, 30, N'Stack', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (113, 30, N'Binary tree', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (114, 30, N'Queue', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (115, 30, N'Directed graph', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (116, 31, N'XML', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (117, 31, N'POST', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (118, 31, N'REST', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (119, 31, N'JSON', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (120, 31, N'Binary ', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (121, 31, N'SOAP', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (122, 32, N'Agile', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (123, 32, N'SCAM', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (124, 32, N'Waterfall Mode', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (125, 32, N'Rapid', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (126, 32, N'Datalark', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (139, 37, N'Леша гей', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (140, 37, N'Леша норм', 0)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (141, 38, N'выаывавыа', 1)
GO
INSERT [dbo].[Answers] ([Id], [QuestionId], [Text], [IsCorrect]) VALUES (142, 38, N'ывавыаыаы', 0)
GO
SET IDENTITY_INSERT [dbo].[Answers] OFF
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'6cf01089-0890-4b85-8f75-c050aaead80e', N'User', N'USER', NULL)
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'b3b44a95-430e-43d4-862a-810f49705981', N'Admin', N'ADMIN', NULL)
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'1d21474e-a254-40c4-a32a-79ed147645aa', N'6cf01089-0890-4b85-8f75-c050aaead80e')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'be47c238-33c4-429b-8d0a-27b12dc14505', N'6cf01089-0890-4b85-8f75-c050aaead80e')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'1d21474e-a254-40c4-a32a-79ed147645aa', N'b3b44a95-430e-43d4-862a-810f49705981')
GO
INSERT [dbo].[AspNetUsers] ([Id], [Name], [Surname], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'1d21474e-a254-40c4-a32a-79ed147645aa', N'1', N'', N'1@1.com', N'1@1.COM', N'1@1.com', N'1@1.COM', 1, N'AQAAAAIAAYagAAAAEDjqhyj9dtOf+/tFAOirTIjmjvNy8e+r1kmG+rxEU8xDMwHJl+oBqcXyyAKsUdvm8g==', N'LHALHNGHUVJTCB24HPJS3KQK3LN3H52V', N'e539f1c6-f56f-43a2-b3e8-08bd70901333', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [Name], [Surname], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'5328e587-251f-4f02-9d79-f4dfccae023c', N'Test', N'Test', N'TestUser', NULL, NULL, NULL, 0, NULL, N'e4e96d11-6db4-41df-92e2-8096e52240c1', N'0733a141-df04-4717-ae0f-83767851d6e2', NULL, 1, 1, NULL, 1, 1)
GO
INSERT [dbo].[AspNetUsers] ([Id], [Name], [Surname], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'be47c238-33c4-429b-8d0a-27b12dc14505', N'Mi', N'Su', N'aas@fsa.ru', N'AAS@FSA.RU', N'aas@fsa.ru', N'AAS@FSA.RU', 0, N'AQAAAAIAAYagAAAAEH9ZDT8zRfG3nmhNWf49wWtWfFDizZvRs/uL+BzYBqoVm+s/YwhG8/e/tSbohJy28g==', N'IIFOIY6D4NCTCYHGN6667KNY374UZ4U2', N'5eae2936-2119-4f76-95c7-4f4280ee8e8d', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[Keys] ([Id], [Version], [Created], [Use], [Algorithm], [IsX509Certificate], [DataProtected], [Data]) VALUES (N'F0A407B3F0E5AA9B1C903E8A5F544175', 1, CAST(N'2024-05-20T14:58:19.8440335' AS DateTime2), N'signing', N'RS256', 0, 1, N'CfDJ8FV7MUnsQMtBiJgE8dq0V0wYvJIOxu7Xbb7yzmai-yGzg6JAADyEOTSzpa5chFSJe_B0woSAjAzhPraCZBco3epHEnfxCOYnuoQSgkNLDvtXh775tticu8BbCLqO79VtGcm5Au3GxDAmgVWpfECyYRmhZs1KhGsxsNHXEBx1J0tubv3Qcp0IR2X_4cN2RswIc3eB5EYOjMOqoQ81g5sLuRgDFwiPQdJmG2rLAVSH1R6qGJ5HVbcERO0H4jHDm9-OJGw_zLj748RtSAvaNmREjsLJX2fIbBqihQsMFqp5SWDeU2a04IC1RmFRpGYlk6DEENE68es_atog119Sa7mmxL3bjw5SF9g8beyYOfTuozzVhgV-FYsC28YDGtmmZsC-qaZQ39XoIq5H4ztKzQuBKpi_SPrk9pHDQ7ua2rnkSnAynzhoKhSFHgJG4Hjr0Lm2MTF_sLFxBGmDlnYMgI6Yx2bjsRW9B6LSsbYyFlXsMxjrcvP0FtBlP02M4OLBfbpkzR6DiUITfTbca1Ie2sEMhIP79aCTw-lqDtHKJ6kBmm84NRd8h7ulF5dEYLLSCWdS0QOuxZSCu-4af-PN0YTNV14H1JFn9VBn--nlE8mgKATcC-Hx78xZhhOv8CVtXfMnlZOsLF4EaYo0GwJZC6oDLz04aejocHC2viZLpIkvuXCx4uh6oDH-c4-O-Vkf8ATp9d9liKccmHHyyRXEY6H2E6hrnWC9EhcFK29dG4egQkl8ZG6JRzqK3STFzD4H1jtIMtuWoilyn7KkZSQ-CfktEpF3hZomuZtf2G6FyiUMTfOyG-vYBheomc4uSeEWK_fNr64CMfHZxQ_jxhM2PEaSBSFUxVpa2DZNk1sYj3tAQlVmwQRf-QLQkJRRY9KbayID_ElhQI_TVi9oUfvv18753SoaAyxuXeK4OeoT2bZmyszrRGl3m6QybMQoqFdq60oAxAdXx9n-wR7e-f5k6Ck8xRbTwIXpHwl247JZk7MTZDvrRR5ScbnJ3lukr8iByT2nZCUQynYiFXrQ4CvcxSGxyOLCotRT_w7m37CqwJ6kdHFeH377WUKXPpsQhzlFffwBhlYU-vcp_Qiy40Q7b2dFxdF0b0SyUStbwbgi0YkOBxLVRZ-mXeN3jy6TFHdo0KEmHiHgE7aIYWUwEPpGL_yyYa6y3Wc48ZXm86eb9RYJrXjeNPgDBuNHlZZUzWUanKmHRYVmH1JxcIwgdLg1kw6MLDn_yIzOec1-DWIOPH3szkq2oEfVpNuThA73XmXIR96SfvWBnkBUlInX7EqSG8NmKveUvnUuTC1Rw-NZ-SkW3dFnWarVXfr0TvQ12sasKdP_bq1jek2eGGbFwKlJqfY9nTbIgXdQTinqwVgKXWJ6TLYqoMFWtk9a_lcejttekxijTgq8n9A6M_rjo_w1OFd-dgw-F5Qz7q1HPs7mKJpCANjtqONHnBVem8u5iODP0nBYUk7pdH9IMeld3u3Dirsdm97VylhqDP-kIMoh_zhWaTesJojs_pjx-ejj1KHq9qPsO2wmZIcgoIcRH03-2EkV8-r0nxVjX5uqx9A-BvJNGnVIRqYPUCkYJq3Dxyp1Gtxb1wXayC7oxaWcBiula341C5I0tUmbJQ9vLv5Rb93F5ojQ5wIVgBKgZib8y2PS9Dl_DZKQvWRz7Jd1M6M12YuD2UudzHDC8tIExw4dSQqbi6-qm1S5D2DWJ2wcriS1uKXx-hbPvpp6F2UYOi9ovOvF9ofx-KfrmlTn2gYJhf4uK-pYrees9pSZo-M8Fczf2yxKw-pQKEz6qKU8zQuAcONdajOSL_isNIjH6KQav7aHmHl0xcOu5_rtMqdIVFlR5pxNRAtdqWo8DpXGNn7n7RTguCPP6E5kMEBOD7M37PPbPk6GKH7-0bz32D73R66fSgZMikI2t_UhYEAQNFxnLrL0Z1-YATAowMRNc7aLZKRm2OLpZXIF41Kyxohk22ua1oXEYnMGgxoDoFxM4ELDDeTIWw4JyCvelhLSHh8R0WOlu1lMFv4FwB__dB0ofFCFZj9pZzP_WVl2yd6xQIEiUy8hIGaIyFF_2Vvz7oHEJqL3hv7Bb0vYq72P1SDXg_UI5iZCeupVOdfVMUu-Y3-VMX3F8VhWMFe62zNd7cZhvsZ2H6WXgsJ34SM4NEAgY43iOMkLxgmh66209r4Virx-l6bY1gupSr1wo_NHnuWCgUDSfCjO77ZVEv8f1xiBMZgcqIYphQaSXGeKrc5cp2OsDEYA7E9g2NMp4gU4vg3kuDxbChsC7wsUkzUkUSdW5mt_r1I2zK_TbtzHUu6v5fB-kVTtt7YsMLepY5jLGx2ERbDN3lxFgiWKEyN4U960U-jZepTe3OzG-xQ83hJWxwJJfOlc8oR2CiH6VPaMHoeKhprnAK-8M8q2LxIFm2DS1UKmtZVhVgG5CS_KlpyJhT6fnTmMAhp21g3yo_W40fExZOoTm-5a')
GO
SET IDENTITY_INSERT [dbo].[Questions] ON 

GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (1, 1, N'What is CLR?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (2, 1, N'What does EntityFramework allow?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (3, 1, N'What are the main data types in c#?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (4, 1, N'What is the difference between value types and reference types?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (5, 1, N'Can the String type be passed by reference?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (6, 1, N'What''s the difference between String and StringBuilder?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (7, 1, N'How is data passed from method to method?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (8, 1, N'What are named arguments', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (9, 1, N'Why is C# called an object-oriented language?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (10, 1, N'What is the main difference between C# and JavaScript?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (11, 1, N'How does C# solve the memory cleanup problem?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (12, 1, N'What is the difference between Scruct and Class?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (13, 1, N'Generics: what is it and what problem do they solve?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (14, 1, N'What is unmanaged code?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (15, 1, N'Can we create a constructor in a static class?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (16, 1, N'Access Modifiers', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (17, 1, N'Who can access protected variables?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (18, 1, N'What is the benefit of using an Interface?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (19, 1, N'Can an Interface implement methods?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (20, 1, N'Can an Interface describe properties?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (21, 1, N'What is Entity Framework?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (22, 1, N'What is a using directive, when and what is it used for?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (23, 1, N'What is JSON?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (24, 1, N'What is needed so that our collection can be iterated by ForEach?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (25, 2, N'Is the following statement true?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (26, 2, N'What digit does the status code begin with, signaling an error on the server side?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (27, 2, N'Decryption and encryption are the features of?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (28, 2, N'Which feature of OOP indicates code reusability?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (29, 2, N'What is Dependency Injection used for', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (30, 2, N'Which of the following data structures implement FIFO asset management?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (31, 2, N'Which of the following serialization protocols exist?', NULL, NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (32, 2, N'What development methodologies exist?', N'https://firebasestorage.googleapis.com/v0/b/lxuploadimage.appspot.com/o/questionImages%2F32.jpg?alt=media&token=0a6c83bb-0743-4f83-af5e-a1720e9d313d', NULL)
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (37, 4, N'Базик', N'https://firebasestorage.googleapis.com/v0/b/lxuploadimage.appspot.com/o/questionImages%2F37.jpg?alt=media&token=cc215e67-a262-499b-96a2-48541410a280', N' public async Task CreateAsync(Test entity)
 {
     await this.testSpaceDbContext.Tests.AddAsync(entity);
     await this.testSpaceDbContext.SaveChangesAsync();
 }')
GO
INSERT [dbo].[Questions] ([Id], [TestId], [Text], [ImagePath], [CodeSnippet]) VALUES (38, 4, N'Оп', NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Questions] OFF
GO
SET IDENTITY_INSERT [dbo].[TestResults] ON 

GO
INSERT [dbo].[TestResults] ([Id], [UserId], [StartedAt], [FinishedAt], [TestScore], [TestId], [QuestionSnapshots], [TestSnapshot]) VALUES (1, N'be47c238-33c4-429b-8d0a-27b12dc14505', CAST(N'2024-05-21T22:12:18.8437335' AS DateTime2), CAST(N'2024-05-21T22:12:58.8033125' AS DateTime2), 29.17, 1, N'[{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is CLR?","UserAnswersSnapshots":[{"AnswerId":1,"IsCorrect":true,"IsSelected":false,"Text":"Common language runtime"},{"AnswerId":2,"IsCorrect":false,"IsSelected":false,"Text":"Exception handling mechanism"},{"AnswerId":3,"IsCorrect":false,"IsSelected":true,"Text":"Memory release mechanism"},{"AnswerId":4,"IsCorrect":false,"IsSelected":false,"Text":"Code containing a set of instructions"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What does EntityFramework allow?","UserAnswersSnapshots":[{"AnswerId":5,"IsCorrect":true,"IsSelected":false,"Text":"Abstract from the database and work with data regardless of storage"},{"AnswerId":6,"IsCorrect":false,"IsSelected":true,"Text":"Create applications regardless of which OS the code will run on"},{"AnswerId":7,"IsCorrect":false,"IsSelected":false,"Text":"Use the latest versions of C# and Visual Studio"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What are the main data types in c#?","UserAnswersSnapshots":[{"AnswerId":8,"IsCorrect":true,"IsSelected":false,"Text":"Reference, value, primitive"},{"AnswerId":9,"IsCorrect":false,"IsSelected":false,"Text":"CustomTypes, reference, value"},{"AnswerId":10,"IsCorrect":false,"IsSelected":true,"Text":"Value, reference"},{"AnswerId":11,"IsCorrect":false,"IsSelected":false,"Text":"String, Object, Double, Int32, Int64"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is the difference between value types and reference types?","UserAnswersSnapshots":[{"AnswerId":12,"IsCorrect":true,"IsSelected":false,"Text":"Value types are more used in code than reference types"},{"AnswerId":13,"IsCorrect":false,"IsSelected":false,"Text":"Almost nothing, since reference types still refer to value types"},{"AnswerId":14,"IsCorrect":false,"IsSelected":true,"Text":"Value types significantly outnumber reference types in terms of memory footprint"},{"AnswerId":15,"IsCorrect":false,"IsSelected":false,"Text":"Reference types reside on the managed heap, value on the stack"},{"AnswerId":16,"IsCorrect":false,"IsSelected":false,"Text":"For reference types, space is allocated on the hard disk, for significant types - in RAM"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can the String type be passed by reference?","UserAnswersSnapshots":[{"AnswerId":17,"IsCorrect":true,"IsSelected":false,"Text":"Yes, it\u0027s a reference type, and like all reference types, it can be passed by reference."},{"AnswerId":18,"IsCorrect":false,"IsSelected":true,"Text":"It depends on Visual Studio settings"},{"AnswerId":19,"IsCorrect":false,"IsSelected":false,"Text":"No, strings are immutable, their value cannot be changed after creation"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What\u0027s the difference between String and StringBuilder?","UserAnswersSnapshots":[{"AnswerId":20,"IsCorrect":true,"IsSelected":true,"Text":"StringBuilder has less \u0022weight\u0022"},{"AnswerId":21,"IsCorrect":false,"IsSelected":false,"Text":"StringBuilder is a deprecated type that has to be supported because older applications still exist."},{"AnswerId":22,"IsCorrect":false,"IsSelected":false,"Text":"Which StringBuilder? This type doesn\u0027t exist at all."},{"AnswerId":23,"IsCorrect":false,"IsSelected":false,"Text":"When the String type is changed, a new string is always created, when the StringBuilder is changed, the current string is changed."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"How is data passed from method to method?","UserAnswersSnapshots":[{"AnswerId":24,"IsCorrect":true,"IsSelected":false,"Text":"Using a special JSON format"},{"AnswerId":25,"IsCorrect":false,"IsSelected":true,"Text":"Using Method Parameters"},{"AnswerId":26,"IsCorrect":false,"IsSelected":false,"Text":"With the help of a teammate"},{"AnswerId":27,"IsCorrect":false,"IsSelected":false,"Text":"Using EntityFramework"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What are named arguments","UserAnswersSnapshots":[{"AnswerId":28,"IsCorrect":true,"IsSelected":false,"Text":"These are any arguments (all arguments have their own name)."},{"AnswerId":29,"IsCorrect":false,"IsSelected":true,"Text":"These are the options that use the reserved names."},{"AnswerId":30,"IsCorrect":false,"IsSelected":false,"Text":"These are the arguments whose names we force when creating an object."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"Why is C# called an object-oriented language?","UserAnswersSnapshots":[{"AnswerId":31,"IsCorrect":true,"IsSelected":true,"Text":"Because it was necessary to somehow distinguish between languages like C and C#."},{"AnswerId":32,"IsCorrect":false,"IsSelected":false,"Text":"Because in C# we operate on objects."},{"AnswerId":33,"IsCorrect":false,"IsSelected":false,"Text":"Because the C# language allows us to navigate the code more."},{"AnswerId":34,"IsCorrect":false,"IsSelected":false,"Text":"Because it is very similar to C\u002B\u002B, and C\u002B\u002B is an object-oriented language."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is the main difference between C# and JavaScript?","UserAnswersSnapshots":[{"AnswerId":35,"IsCorrect":true,"IsSelected":false,"Text":"Everything is simple here, one language is used to write the Backend, the second - for the Frontend, this is the main difference."},{"AnswerId":36,"IsCorrect":false,"IsSelected":true,"Text":"C# is an object-oriented language, JavaScript is not."},{"AnswerId":37,"IsCorrect":false,"IsSelected":false,"Text":"There are no differences, these are languages from different companies."},{"AnswerId":38,"IsCorrect":false,"IsSelected":false,"Text":"C# applications can be compiled on Linux, JavaScript cannot."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"How does C# solve the memory cleanup problem?","UserAnswersSnapshots":[{"AnswerId":39,"IsCorrect":true,"IsSelected":false,"Text":"There is a special mechanism for this, (GC) which is responsible for garbage collection."},{"AnswerId":40,"IsCorrect":false,"IsSelected":false,"Text":"We must constantly remember that unused objects must be deleted."},{"AnswerId":41,"IsCorrect":false,"IsSelected":true,"Text":"It is necessary to use the Using directive more often."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is the difference between Scruct and Class?","UserAnswersSnapshots":[{"AnswerId":42,"IsCorrect":true,"IsSelected":true,"Text":"Struct is an obsolete type that cannot be used, every time we create a Struct we must mark it with the Obsolete attribute."},{"AnswerId":43,"IsCorrect":true,"IsSelected":true,"Text":"Struct is a value type and Class is a reference type."},{"AnswerId":44,"IsCorrect":false,"IsSelected":false,"Text":"Struct is the same as Class, only serves to denote small classes."},{"AnswerId":45,"IsCorrect":false,"IsSelected":false,"Text":"Struct is generally from JavaScript and has nothing to do with C#."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"Generics: what is it and what problem do they solve?","UserAnswersSnapshots":[{"AnswerId":46,"IsCorrect":true,"IsSelected":true,"Text":"Serves to generate random values."},{"AnswerId":47,"IsCorrect":false,"IsSelected":false,"Text":"This marks the main Class, and serves to be able to use previously defined methods."},{"AnswerId":48,"IsCorrect":false,"IsSelected":false,"Text":"This is a generic mechanism that allows you to substitute any type in a method or class, thereby avoiding the use of boxing and unboxing."},{"AnswerId":49,"IsCorrect":false,"IsSelected":false,"Text":"It\u0027s just \u0022syntactic sugar\u0022 that serves to make it easier to write code."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is unmanaged code?","UserAnswersSnapshots":[{"AnswerId":50,"IsCorrect":true,"IsSelected":false,"Text":"This is code that we didn\u0027t write, so we can\u0027t control it."},{"AnswerId":51,"IsCorrect":false,"IsSelected":false,"Text":"This is a code in which we absolutely do not understand what is happening, so we cannot influence it."},{"AnswerId":52,"IsCorrect":false,"IsSelected":true,"Text":"Code that doesn\u0027t run in the CLR."},{"AnswerId":53,"IsCorrect":false,"IsSelected":false,"Text":"Code uploaded on GitHub."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can we create a constructor in a static class?","UserAnswersSnapshots":[{"AnswerId":54,"IsCorrect":true,"IsSelected":false,"Text":"Yes."},{"AnswerId":55,"IsCorrect":false,"IsSelected":false,"Text":"No."},{"AnswerId":56,"IsCorrect":false,"IsSelected":true,"Text":"We can, if the class has at least one non-static method."},{"AnswerId":57,"IsCorrect":false,"IsSelected":false,"Text":"No, only if you do not enable this option in the Visual Studio settings."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Access Modifiers","UserAnswersSnapshots":[{"AnswerId":58,"IsCorrect":true,"IsSelected":false,"Text":"Private, public, private protected, protected, internal, protected internal"},{"AnswerId":59,"IsCorrect":false,"IsSelected":false,"Text":"Private, public, public protected, protected, internal, public internal"},{"AnswerId":60,"IsCorrect":false,"IsSelected":true,"Text":"Private, public, public protected, protected, internal, public internal, private internal"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"Who can access protected variables?","UserAnswersSnapshots":[{"AnswerId":61,"IsCorrect":true,"IsSelected":true,"Text":"Such class components are available only in its assembly."},{"AnswerId":62,"IsCorrect":false,"IsSelected":false,"Text":"Such class components are accessible from anywhere in its class or in derived classes."},{"AnswerId":63,"IsCorrect":false,"IsSelected":false,"Text":"Such class components are available to all team members."},{"AnswerId":64,"IsCorrect":false,"IsSelected":false,"Text":"Nobody, this is a protected class, and serves to work only inside this class."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is the benefit of using an Interface?","UserAnswersSnapshots":[{"AnswerId":65,"IsCorrect":true,"IsSelected":true,"Text":"Interface allows us to implement loose coupling"},{"AnswerId":66,"IsCorrect":false,"IsSelected":false,"Text":"As such, there is no advantage, Interface came to replace Abstract classes"},{"AnswerId":67,"IsCorrect":false,"IsSelected":false,"Text":"Interface should only be used when we need multiple inheritance"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can an Interface implement methods?","UserAnswersSnapshots":[{"AnswerId":68,"IsCorrect":true,"IsSelected":false,"Text":"No, it can only define"},{"AnswerId":69,"IsCorrect":false,"IsSelected":true,"Text":"It can if they are marked as virtual"},{"AnswerId":70,"IsCorrect":false,"IsSelected":false,"Text":"It can if we use a new version of the C# language"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can an Interface describe properties?","UserAnswersSnapshots":[{"AnswerId":71,"IsCorrect":true,"IsSelected":false,"Text":"Yes, if they are marked as virtual"},{"AnswerId":72,"IsCorrect":false,"IsSelected":true,"Text":"No, only methods are described in Interface"},{"AnswerId":73,"IsCorrect":false,"IsSelected":false,"Text":"Yes"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is Entity Framework?","UserAnswersSnapshots":[{"AnswerId":74,"IsCorrect":true,"IsSelected":false,"Text":"It is an open source ORM framework for ADO.NET that is part of the .NET Framework."},{"AnswerId":75,"IsCorrect":false,"IsSelected":true,"Text":"This is a technology that allows us to use C# types"},{"AnswerId":76,"IsCorrect":false,"IsSelected":false,"Text":"This is what IL code is generated with."},{"AnswerId":77,"IsCorrect":false,"IsSelected":false,"Text":"This is the last thing I will use in my application."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is a using directive, when and what is it used for?","UserAnswersSnapshots":[{"AnswerId":78,"IsCorrect":true,"IsSelected":false,"Text":"Often used in opening a database connection session, opening a file open thread."},{"AnswerId":79,"IsCorrect":false,"IsSelected":false,"Text":"Used to connect relational databases"},{"AnswerId":80,"IsCorrect":false,"IsSelected":true,"Text":"Used to connect non-relational databases"},{"AnswerId":81,"IsCorrect":false,"IsSelected":false,"Text":"Used to debug an application"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is JSON?","UserAnswersSnapshots":[{"AnswerId":82,"IsCorrect":true,"IsSelected":false,"Text":"This is developer\u2019s nickname ( Jason Statham )"},{"AnswerId":83,"IsCorrect":false,"IsSelected":false,"Text":"Text exchange data format based on JavaScript."},{"AnswerId":84,"IsCorrect":false,"IsSelected":false,"Text":"Text-based data exchange format based on XML."},{"AnswerId":85,"IsCorrect":false,"IsSelected":true,"Text":"This is an extension that allows the use of JavaScript in the application."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is needed so that our collection can be iterated by ForEach?","UserAnswersSnapshots":[{"AnswerId":86,"IsCorrect":true,"IsSelected":true,"Text":"All you need to do is write array.ForEach( x =\u003E x\u2026..)"},{"AnswerId":87,"IsCorrect":false,"IsSelected":false,"Text":"We need to make sure our collection implements the IEnumerable interface."},{"AnswerId":88,"IsCorrect":false,"IsSelected":false,"Text":"Our collection needs to be sorted"},{"AnswerId":89,"IsCorrect":false,"IsSelected":false,"Text":"We need to make sure our collection implements the IEnumerable interface and only has primitive types."}]}]', N'{"CreationDate":"2023-06-16T10:50:48.5211705","Description":"Test \u0022.NET Welcome\u0022 is designed to assess the knowledge and skills of the developer in working with the .NET framework. This test includes a wide range of .NET-related questions, such as C# syntax, .NET Core, ASP.NET , Entity Framework, LINQ and many others.","Duration":"00:20:00","Name":".NET Welcome test","TestId":1,"UserNameCreate":"1@1.com"}')
GO
INSERT [dbo].[TestResults] ([Id], [UserId], [StartedAt], [FinishedAt], [TestScore], [TestId], [QuestionSnapshots], [TestSnapshot]) VALUES (11, N'1d21474e-a254-40c4-a32a-79ed147645aa', CAST(N'2024-05-26T18:24:48.7615767' AS DateTime2), CAST(N'2024-05-26T18:44:22.5112984' AS DateTime2), 41.67, 1, N'[{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is CLR?","UserAnswersSnapshots":[{"AnswerId":1,"IsCorrect":true,"IsSelected":true,"Text":"Common language runtime"},{"AnswerId":2,"IsCorrect":false,"IsSelected":false,"Text":"Exception handling mechanism"},{"AnswerId":3,"IsCorrect":false,"IsSelected":false,"Text":"Memory release mechanism"},{"AnswerId":4,"IsCorrect":false,"IsSelected":false,"Text":"Code containing a set of instructions"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What does EntityFramework allow?","UserAnswersSnapshots":[{"AnswerId":5,"IsCorrect":true,"IsSelected":true,"Text":"Abstract from the database and work with data regardless of storage"},{"AnswerId":6,"IsCorrect":false,"IsSelected":false,"Text":"Create applications regardless of which OS the code will run on"},{"AnswerId":7,"IsCorrect":false,"IsSelected":false,"Text":"Use the latest versions of C# and Visual Studio"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What are the main data types in c#?","UserAnswersSnapshots":[{"AnswerId":8,"IsCorrect":true,"IsSelected":false,"Text":"Reference, value, primitive"},{"AnswerId":9,"IsCorrect":false,"IsSelected":false,"Text":"CustomTypes, reference, value"},{"AnswerId":10,"IsCorrect":false,"IsSelected":true,"Text":"Value, reference"},{"AnswerId":11,"IsCorrect":false,"IsSelected":false,"Text":"String, Object, Double, Int32, Int64"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is the difference between value types and reference types?","UserAnswersSnapshots":[{"AnswerId":12,"IsCorrect":true,"IsSelected":false,"Text":"Value types are more used in code than reference types"},{"AnswerId":13,"IsCorrect":false,"IsSelected":false,"Text":"Almost nothing, since reference types still refer to value types"},{"AnswerId":14,"IsCorrect":false,"IsSelected":false,"Text":"Value types significantly outnumber reference types in terms of memory footprint"},{"AnswerId":15,"IsCorrect":false,"IsSelected":true,"Text":"Reference types reside on the managed heap, value on the stack"},{"AnswerId":16,"IsCorrect":false,"IsSelected":false,"Text":"For reference types, space is allocated on the hard disk, for significant types - in RAM"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can the String type be passed by reference?","UserAnswersSnapshots":[{"AnswerId":17,"IsCorrect":true,"IsSelected":false,"Text":"Yes, it\u0027s a reference type, and like all reference types, it can be passed by reference."},{"AnswerId":18,"IsCorrect":false,"IsSelected":false,"Text":"It depends on Visual Studio settings"},{"AnswerId":19,"IsCorrect":false,"IsSelected":true,"Text":"No, strings are immutable, their value cannot be changed after creation"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What\u0027s the difference between String and StringBuilder?","UserAnswersSnapshots":[{"AnswerId":20,"IsCorrect":true,"IsSelected":false,"Text":"StringBuilder has less \u0022weight\u0022"},{"AnswerId":21,"IsCorrect":false,"IsSelected":false,"Text":"StringBuilder is a deprecated type that has to be supported because older applications still exist."},{"AnswerId":22,"IsCorrect":false,"IsSelected":false,"Text":"Which StringBuilder? This type doesn\u0027t exist at all."},{"AnswerId":23,"IsCorrect":false,"IsSelected":true,"Text":"When the String type is changed, a new string is always created, when the StringBuilder is changed, the current string is changed."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"How is data passed from method to method?","UserAnswersSnapshots":[{"AnswerId":24,"IsCorrect":true,"IsSelected":false,"Text":"Using a special JSON format"},{"AnswerId":25,"IsCorrect":false,"IsSelected":true,"Text":"Using Method Parameters"},{"AnswerId":26,"IsCorrect":false,"IsSelected":false,"Text":"With the help of a teammate"},{"AnswerId":27,"IsCorrect":false,"IsSelected":false,"Text":"Using EntityFramework"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What are named arguments","UserAnswersSnapshots":[{"AnswerId":28,"IsCorrect":true,"IsSelected":false,"Text":"These are any arguments (all arguments have their own name)."},{"AnswerId":29,"IsCorrect":false,"IsSelected":true,"Text":"These are the options that use the reserved names."},{"AnswerId":30,"IsCorrect":false,"IsSelected":false,"Text":"These are the arguments whose names we force when creating an object."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Why is C# called an object-oriented language?","UserAnswersSnapshots":[{"AnswerId":31,"IsCorrect":true,"IsSelected":false,"Text":"Because it was necessary to somehow distinguish between languages like C and C#."},{"AnswerId":32,"IsCorrect":false,"IsSelected":true,"Text":"Because in C# we operate on objects."},{"AnswerId":33,"IsCorrect":false,"IsSelected":false,"Text":"Because the C# language allows us to navigate the code more."},{"AnswerId":34,"IsCorrect":false,"IsSelected":false,"Text":"Because it is very similar to C\u002B\u002B, and C\u002B\u002B is an object-oriented language."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is the main difference between C# and JavaScript?","UserAnswersSnapshots":[{"AnswerId":35,"IsCorrect":true,"IsSelected":true,"Text":"Everything is simple here, one language is used to write the Backend, the second - for the Frontend, this is the main difference."},{"AnswerId":36,"IsCorrect":false,"IsSelected":false,"Text":"C# is an object-oriented language, JavaScript is not."},{"AnswerId":37,"IsCorrect":false,"IsSelected":false,"Text":"There are no differences, these are languages from different companies."},{"AnswerId":38,"IsCorrect":false,"IsSelected":false,"Text":"C# applications can be compiled on Linux, JavaScript cannot."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"How does C# solve the memory cleanup problem?","UserAnswersSnapshots":[{"AnswerId":39,"IsCorrect":true,"IsSelected":true,"Text":"There is a special mechanism for this, (GC) which is responsible for garbage collection."},{"AnswerId":40,"IsCorrect":false,"IsSelected":false,"Text":"We must constantly remember that unused objects must be deleted."},{"AnswerId":41,"IsCorrect":false,"IsSelected":false,"Text":"It is necessary to use the Using directive more often."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is the difference between Scruct and Class?","UserAnswersSnapshots":[{"AnswerId":42,"IsCorrect":true,"IsSelected":true,"Text":"Struct is an obsolete type that cannot be used, every time we create a Struct we must mark it with the Obsolete attribute."},{"AnswerId":43,"IsCorrect":true,"IsSelected":true,"Text":"Struct is a value type and Class is a reference type."},{"AnswerId":44,"IsCorrect":false,"IsSelected":false,"Text":"Struct is the same as Class, only serves to denote small classes."},{"AnswerId":45,"IsCorrect":false,"IsSelected":false,"Text":"Struct is generally from JavaScript and has nothing to do with C#."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Generics: what is it and what problem do they solve?","UserAnswersSnapshots":[{"AnswerId":46,"IsCorrect":true,"IsSelected":false,"Text":"Serves to generate random values."},{"AnswerId":47,"IsCorrect":false,"IsSelected":false,"Text":"This marks the main Class, and serves to be able to use previously defined methods."},{"AnswerId":48,"IsCorrect":false,"IsSelected":true,"Text":"This is a generic mechanism that allows you to substitute any type in a method or class, thereby avoiding the use of boxing and unboxing."},{"AnswerId":49,"IsCorrect":false,"IsSelected":false,"Text":"It\u0027s just \u0022syntactic sugar\u0022 that serves to make it easier to write code."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is unmanaged code?","UserAnswersSnapshots":[{"AnswerId":50,"IsCorrect":true,"IsSelected":true,"Text":"This is code that we didn\u0027t write, so we can\u0027t control it."},{"AnswerId":51,"IsCorrect":false,"IsSelected":false,"Text":"This is a code in which we absolutely do not understand what is happening, so we cannot influence it."},{"AnswerId":52,"IsCorrect":false,"IsSelected":false,"Text":"Code that doesn\u0027t run in the CLR."},{"AnswerId":53,"IsCorrect":false,"IsSelected":false,"Text":"Code uploaded on GitHub."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"Can we create a constructor in a static class?","UserAnswersSnapshots":[{"AnswerId":54,"IsCorrect":true,"IsSelected":true,"Text":"Yes."},{"AnswerId":55,"IsCorrect":false,"IsSelected":false,"Text":"No."},{"AnswerId":56,"IsCorrect":false,"IsSelected":false,"Text":"We can, if the class has at least one non-static method."},{"AnswerId":57,"IsCorrect":false,"IsSelected":false,"Text":"No, only if you do not enable this option in the Visual Studio settings."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Access Modifiers","UserAnswersSnapshots":[{"AnswerId":58,"IsCorrect":true,"IsSelected":false,"Text":"Private, public, private protected, protected, internal, protected internal"},{"AnswerId":59,"IsCorrect":false,"IsSelected":true,"Text":"Private, public, public protected, protected, internal, public internal"},{"AnswerId":60,"IsCorrect":false,"IsSelected":false,"Text":"Private, public, public protected, protected, internal, public internal, private internal"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Who can access protected variables?","UserAnswersSnapshots":[{"AnswerId":61,"IsCorrect":true,"IsSelected":false,"Text":"Such class components are available only in its assembly."},{"AnswerId":62,"IsCorrect":false,"IsSelected":false,"Text":"Such class components are accessible from anywhere in its class or in derived classes."},{"AnswerId":63,"IsCorrect":false,"IsSelected":false,"Text":"Such class components are available to all team members."},{"AnswerId":64,"IsCorrect":false,"IsSelected":true,"Text":"Nobody, this is a protected class, and serves to work only inside this class."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is the benefit of using an Interface?","UserAnswersSnapshots":[{"AnswerId":65,"IsCorrect":true,"IsSelected":true,"Text":"Interface allows us to implement loose coupling"},{"AnswerId":66,"IsCorrect":false,"IsSelected":false,"Text":"As such, there is no advantage, Interface came to replace Abstract classes"},{"AnswerId":67,"IsCorrect":false,"IsSelected":false,"Text":"Interface should only be used when we need multiple inheritance"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can an Interface implement methods?","UserAnswersSnapshots":[{"AnswerId":68,"IsCorrect":true,"IsSelected":false,"Text":"No, it can only define"},{"AnswerId":69,"IsCorrect":false,"IsSelected":true,"Text":"It can if they are marked as virtual"},{"AnswerId":70,"IsCorrect":false,"IsSelected":false,"Text":"It can if we use a new version of the C# language"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"Can an Interface describe properties?","UserAnswersSnapshots":[{"AnswerId":71,"IsCorrect":true,"IsSelected":false,"Text":"Yes, if they are marked as virtual"},{"AnswerId":72,"IsCorrect":false,"IsSelected":true,"Text":"No, only methods are described in Interface"},{"AnswerId":73,"IsCorrect":false,"IsSelected":false,"Text":"Yes"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is Entity Framework?","UserAnswersSnapshots":[{"AnswerId":74,"IsCorrect":true,"IsSelected":true,"Text":"It is an open source ORM framework for ADO.NET that is part of the .NET Framework."},{"AnswerId":75,"IsCorrect":false,"IsSelected":false,"Text":"This is a technology that allows us to use C# types"},{"AnswerId":76,"IsCorrect":false,"IsSelected":false,"Text":"This is what IL code is generated with."},{"AnswerId":77,"IsCorrect":false,"IsSelected":false,"Text":"This is the last thing I will use in my application."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"What is a using directive, when and what is it used for?","UserAnswersSnapshots":[{"AnswerId":78,"IsCorrect":true,"IsSelected":true,"Text":"Often used in opening a database connection session, opening a file open thread."},{"AnswerId":79,"IsCorrect":false,"IsSelected":false,"Text":"Used to connect relational databases"},{"AnswerId":80,"IsCorrect":false,"IsSelected":false,"Text":"Used to connect non-relational databases"},{"AnswerId":81,"IsCorrect":false,"IsSelected":false,"Text":"Used to debug an application"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is JSON?","UserAnswersSnapshots":[{"AnswerId":82,"IsCorrect":true,"IsSelected":false,"Text":"This is developer\u2019s nickname ( Jason Statham )"},{"AnswerId":83,"IsCorrect":false,"IsSelected":true,"Text":"Text exchange data format based on JavaScript."},{"AnswerId":84,"IsCorrect":false,"IsSelected":false,"Text":"Text-based data exchange format based on XML."},{"AnswerId":85,"IsCorrect":false,"IsSelected":false,"Text":"This is an extension that allows the use of JavaScript in the application."}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":0,"Text":"What is needed so that our collection can be iterated by ForEach?","UserAnswersSnapshots":[{"AnswerId":86,"IsCorrect":true,"IsSelected":false,"Text":"All you need to do is write array.ForEach( x =\u003E x\u2026..)"},{"AnswerId":87,"IsCorrect":false,"IsSelected":false,"Text":"We need to make sure our collection implements the IEnumerable interface."},{"AnswerId":88,"IsCorrect":false,"IsSelected":false,"Text":"Our collection needs to be sorted"},{"AnswerId":89,"IsCorrect":false,"IsSelected":true,"Text":"We need to make sure our collection implements the IEnumerable interface and only has primitive types."}]}]', N'{"CreationDate":"2023-06-16T10:50:48.5211705","Description":"Test \u0022.NET Welcome\u0022 is designed to assess the knowledge and skills of the developer in working with the .NET framework. This test includes a wide range of .NET-related questions, such as C# syntax, .NET Core, ASP.NET , Entity Framework, LINQ and many others.","Duration":"00:20:00","Name":".NET Welcome test","TestId":1,"UserNameCreate":"1@1.com"}')
GO
INSERT [dbo].[TestResults] ([Id], [UserId], [StartedAt], [FinishedAt], [TestScore], [TestId], [QuestionSnapshots], [TestSnapshot]) VALUES (12, N'1d21474e-a254-40c4-a32a-79ed147645aa', CAST(N'2024-05-26T18:56:32.1234713' AS DateTime2), CAST(N'2024-05-26T18:56:49.6488210' AS DateTime2), 100, 4, N'[{"CodeSnippet":" public async Task CreateAsync(Test entity)\n {\n     await this.testSpaceDbContext.Tests.AddAsync(entity);\n     await this.testSpaceDbContext.SaveChangesAsync();\n }","ImagePath":"https://firebasestorage.googleapis.com/v0/b/lxuploadimage.appspot.com/o/questionImages%2F37.jpg?alt=media\u0026token=cc215e67-a262-499b-96a2-48541410a280","QuestionResult":1,"Text":"\u0411\u0430\u0437\u0438\u043A","UserAnswersSnapshots":[{"AnswerId":139,"IsCorrect":true,"IsSelected":true,"Text":"\u041B\u0435\u0448\u0430 \u0433\u0435\u0439"},{"AnswerId":140,"IsCorrect":false,"IsSelected":false,"Text":"\u041B\u0435\u0448\u0430 \u043D\u043E\u0440\u043C"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"\u041E\u043F","UserAnswersSnapshots":[{"AnswerId":141,"IsCorrect":true,"IsSelected":true,"Text":"\u0432\u044B\u0430\u044B\u0432\u0430\u0432\u044B\u0430"},{"AnswerId":142,"IsCorrect":false,"IsSelected":false,"Text":"\u044B\u0432\u0430\u0432\u044B\u0430\u044B\u0430\u044B"}]}]', N'{"CreationDate":"0001-01-01T00:00:00","Description":"\u0411\u0443\u0431\u043B\u0438\u043A \u0431\u0435\u0437 \u0434\u044B\u0440\u043A\u0438","Duration":"00:10:00","Name":"\u041B\u0435\u0448\u0430 \u041A\u0443\u043F\u0440\u0430\u0446\u0435\u0432\u0438\u0447","TestId":4,"UserNameCreate":""}')
GO
INSERT [dbo].[TestResults] ([Id], [UserId], [StartedAt], [FinishedAt], [TestScore], [TestId], [QuestionSnapshots], [TestSnapshot]) VALUES (13, N'1d21474e-a254-40c4-a32a-79ed147645aa', CAST(N'2024-05-27T13:03:54.9579987' AS DateTime2), CAST(N'2024-05-27T13:04:17.2218950' AS DateTime2), 50, 4, N'[{"CodeSnippet":" public async Task CreateAsync(Test entity)\n {\n     await this.testSpaceDbContext.Tests.AddAsync(entity);\n     await this.testSpaceDbContext.SaveChangesAsync();\n }","ImagePath":"https://firebasestorage.googleapis.com/v0/b/lxuploadimage.appspot.com/o/questionImages%2F37.jpg?alt=media\u0026token=cc215e67-a262-499b-96a2-48541410a280","QuestionResult":0,"Text":"\u0411\u0430\u0437\u0438\u043A","UserAnswersSnapshots":[{"AnswerId":139,"IsCorrect":true,"IsSelected":false,"Text":"\u041B\u0435\u0448\u0430 \u0433\u0435\u0439"},{"AnswerId":140,"IsCorrect":false,"IsSelected":true,"Text":"\u041B\u0435\u0448\u0430 \u043D\u043E\u0440\u043C"}]},{"CodeSnippet":null,"ImagePath":"","QuestionResult":1,"Text":"\u041E\u043F","UserAnswersSnapshots":[{"AnswerId":141,"IsCorrect":true,"IsSelected":true,"Text":"\u0432\u044B\u0430\u044B\u0432\u0430\u0432\u044B\u0430"},{"AnswerId":142,"IsCorrect":false,"IsSelected":false,"Text":"\u044B\u0432\u0430\u0432\u044B\u0430\u044B\u0430\u044B"}]}]', N'{"CreationDate":"0001-01-01T00:00:00","Description":"\u0411\u0443\u0431\u043B\u0438\u043A \u0431\u0435\u0437 \u0434\u044B\u0440\u043A\u0438","Duration":"00:10:00","Name":"\u041B\u0435\u0448\u0430 \u041A\u0443\u043F\u0440\u0430\u0446\u0435\u0432\u0438\u0447","TestId":4,"UserNameCreate":""}')
GO
SET IDENTITY_INSERT [dbo].[TestResults] OFF
GO
SET IDENTITY_INSERT [dbo].[Tests] ON 

GO
INSERT [dbo].[Tests] ([Id], [Name], [Description], [Duration], [CreationDate], [UserNameCreate], [IsPublished]) VALUES (1, N'.NET Welcome test', N'Test ".NET Welcome" is designed to assess the knowledge and skills of the developer in working with the .NET framework. This test includes a wide range of .NET-related questions, such as C# syntax, .NET Core, ASP.NET , Entity Framework, LINQ and many others.', CAST(N'00:20:00' AS Time), CAST(N'2023-06-16T10:50:48.5211705' AS DateTime2), N'1@1.com', 1)
GO
INSERT [dbo].[Tests] ([Id], [Name], [Description], [Duration], [CreationDate], [UserNameCreate], [IsPublished]) VALUES (2, N'What about REST?', N'The "REST" test is designed to assess the knowledge and skills of a developer in the field of RESTful API architecture. Questions may relate to various aspects related to REST, such as HTTP methods, URIs, data formatting, security, authentication, authorization, etc.', CAST(N'00:10:10' AS Time), CAST(N'2023-06-29T12:55:07.8284634' AS DateTime2), N'1@1.com', 1)
GO
INSERT [dbo].[Tests] ([Id], [Name], [Description], [Duration], [CreationDate], [UserNameCreate], [IsPublished]) VALUES (4, N'Леша Купрацевич', N'Бублик без дырки', CAST(N'00:10:00' AS Time), CAST(N'0001-01-01T00:00:00.0000000' AS DateTime2), N'', 1)
GO
SET IDENTITY_INSERT [dbo].[Tests] OFF
GO
CREATE NONCLUSTERED INDEX [IX_Answers_QuestionId] ON [dbo].[Answers]
(
	[QuestionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetRoleClaims_RoleId] ON [dbo].[AspNetRoleClaims]
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE UNIQUE NONCLUSTERED INDEX [RoleNameIndex] ON [dbo].[AspNetRoles]
(
	[NormalizedName] ASC
)
WHERE ([NormalizedName] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetUserClaims_UserId] ON [dbo].[AspNetUserClaims]
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetUserLogins_UserId] ON [dbo].[AspNetUserLogins]
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetUserRoles_RoleId] ON [dbo].[AspNetUserRoles]
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [EmailIndex] ON [dbo].[AspNetUsers]
(
	[NormalizedEmail] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE UNIQUE NONCLUSTERED INDEX [UserNameIndex] ON [dbo].[AspNetUsers]
(
	[NormalizedUserName] ASC
)
WHERE ([NormalizedUserName] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_DeviceCodes_DeviceCode] ON [dbo].[DeviceCodes]
(
	[DeviceCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_DeviceCodes_Expiration] ON [dbo].[DeviceCodes]
(
	[Expiration] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_Keys_Use] ON [dbo].[Keys]
(
	[Use] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_PersistedGrants_ConsumedTime] ON [dbo].[PersistedGrants]
(
	[ConsumedTime] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_PersistedGrants_Expiration] ON [dbo].[PersistedGrants]
(
	[Expiration] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_PersistedGrants_SubjectId_ClientId_Type] ON [dbo].[PersistedGrants]
(
	[SubjectId] ASC,
	[ClientId] ASC,
	[Type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_PersistedGrants_SubjectId_SessionId_Type] ON [dbo].[PersistedGrants]
(
	[SubjectId] ASC,
	[SessionId] ASC,
	[Type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Questions_TestId] ON [dbo].[Questions]
(
	[TestId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_TestResults_TestId] ON [dbo].[TestResults]
(
	[TestId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_TestResults_UserId] ON [dbo].[TestResults]
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Answers]  WITH CHECK ADD  CONSTRAINT [FK_Answers_Questions_QuestionId] FOREIGN KEY([QuestionId])
REFERENCES [dbo].[Questions] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Answers] CHECK CONSTRAINT [FK_Answers_Questions_QuestionId]
GO
ALTER TABLE [dbo].[AspNetRoleClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetRoleClaims] CHECK CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId]
GO
ALTER TABLE [dbo].[AspNetUserClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserClaims] CHECK CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserLogins]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserLogins] CHECK CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserTokens]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AspNetUserTokens] CHECK CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[Questions]  WITH CHECK ADD  CONSTRAINT [FK_Questions_Tests_TestId] FOREIGN KEY([TestId])
REFERENCES [dbo].[Tests] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Questions] CHECK CONSTRAINT [FK_Questions_Tests_TestId]
GO
ALTER TABLE [dbo].[TestResults]  WITH CHECK ADD  CONSTRAINT [FK_TestResults_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[TestResults] CHECK CONSTRAINT [FK_TestResults_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[TestResults]  WITH CHECK ADD  CONSTRAINT [FK_TestResults_Tests_TestId] FOREIGN KEY([TestId])
REFERENCES [dbo].[Tests] ([Id])
GO
ALTER TABLE [dbo].[TestResults] CHECK CONSTRAINT [FK_TestResults_Tests_TestId]
GO
