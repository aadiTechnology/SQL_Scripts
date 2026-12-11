/****** Object:  Table [Transport].[BusAttendance]    Script Date: 26-10-2026 16:54:00 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Transport].[BusAttendance](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[SchoolId] [int] NOT NULL,
	[AcademicYearId] [int] NOT NULL,
	[AttendanceDate] [date] NOT NULL,
	[RouteId] [int] NOT NULL,
	[TransportShiftId] [int] NOT NULL,
	[UserId] [int] NOT NULL,
	[IsPresent] [bit] NOT NULL,
	[RecordStatus] [tinyint] NOT NULL,
	[RecordedById] [int] NOT NULL,
	[SubmittedFlag] [bit] NOT NULL,
	[IsDeleted] [bit] NOT NULL,
	[InsertedById] [int] NULL,
	[InsertedOn] [datetime] NULL,
	[ModifiedById] [int] NULL,
	[ModifiedOn] [datetime] NULL,
 CONSTRAINT [PK_Transport_BusAttendance] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Transport].[GatePass]    Script Date: 26-10-2026 16:54:00 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Transport].[GatePass](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[SchoolId] [int] NOT NULL,
	[AcademicYearId] [int] NOT NULL,
	[UserId] [int] NOT NULL,
	[GatePassDate] [date] NOT NULL,
	[Reason] [nvarchar](500) NOT NULL,
	[IsDeleted] [bit] NOT NULL,
	[InsertedById] [int] NULL,
	[InsertedOn] [datetime] NULL,
	[ModifiedById] [int] NULL,
	[ModifiedOn] [datetime] NULL,
 CONSTRAINT [PK_Transport_GatePass] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Transport].[SportMaster]    Script Date: 26-10-2026 16:54:00 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Transport].[SportMaster](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[SchoolId] [int] NOT NULL,
	[AcademicYearId] [int] NOT NULL,
	[SportName] [nvarchar](100) NOT NULL,
	[IsDeleted] [bit] NOT NULL,
	[InsertedById] [int] NULL,
	[InsertedOn] [datetime] NULL,
	[ModifiedById] [int] NULL,
	[ModifiedOn] [datetime] NULL,
 CONSTRAINT [PK_Transport_SportMaster] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Transport].[SportsAttendance]    Script Date: 26-10-2026 16:54:00 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Transport].[SportsAttendance](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[SchoolId] [int] NOT NULL,
	[AcademicYearId] [int] NOT NULL,
	[AttendanceDate] [date] NOT NULL,
	[SportId] [int] NOT NULL,
	[UserId] [int] NOT NULL,
	[IsPresent] [bit] NOT NULL,
	[RecordStatus] [tinyint] NOT NULL,
	[RecordedById] [int] NOT NULL,
	[SubmittedFlag] [bit] NOT NULL,
	[IsDeleted] [bit] NOT NULL,
	[InsertedById] [int] NULL,
	[InsertedOn] [datetime] NULL,
	[ModifiedById] [int] NULL,
	[ModifiedOn] [datetime] NULL,
 CONSTRAINT [PK_Transport_SportsAttendance] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Transport].[StudentSportRegistration]    Script Date: 26-10-2026 16:54:00 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Transport].[StudentSportRegistration](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[SchoolId] [int] NOT NULL,
	[AcademicYearId] [int] NOT NULL,
	[UserId] [int] NOT NULL,
	[SportId] [int] NOT NULL,
	[IsDeleted] [bit] NOT NULL,
	[InsertedById] [int] NULL,
	[InsertedOn] [datetime] NULL,
	[ModifiedById] [int] NULL,
	[ModifiedOn] [datetime] NULL,
 CONSTRAINT [PK_Transport_StudentSportRegistration] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [Transport].[BusAttendance] ADD  CONSTRAINT [DF_Transport_BusAttendance_IsPresent]  DEFAULT ((0)) FOR [IsPresent]
GO
ALTER TABLE [Transport].[BusAttendance] ADD  CONSTRAINT [DF_Transport_BusAttendance_RecordStatus]  DEFAULT ((1)) FOR [RecordStatus]
GO
ALTER TABLE [Transport].[BusAttendance] ADD  CONSTRAINT [DF_Transport_BusAttendance_SubmittedFlag]  DEFAULT ((0)) FOR [SubmittedFlag]
GO
ALTER TABLE [Transport].[BusAttendance] ADD  CONSTRAINT [DF_Transport_BusAttendance_IsDeleted]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [Transport].[BusAttendance] ADD  CONSTRAINT [DF_Transport_BusAttendance_InsertedOn]  DEFAULT (getdate()) FOR [InsertedOn]
GO
ALTER TABLE [Transport].[GatePass] ADD  CONSTRAINT [DF_Transport_GatePass_IsDeleted]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [Transport].[GatePass] ADD  CONSTRAINT [DF_Transport_GatePass_InsertedOn]  DEFAULT (getdate()) FOR [InsertedOn]
GO
ALTER TABLE [Transport].[SportMaster] ADD  CONSTRAINT [DF_Transport_SportMaster_IsDeleted]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [Transport].[SportMaster] ADD  CONSTRAINT [DF_Transport_SportMaster_InsertedOn]  DEFAULT (getdate()) FOR [InsertedOn]
GO
ALTER TABLE [Transport].[SportsAttendance] ADD  CONSTRAINT [DF_Transport_SportsAttendance_SubmittedFlag]  DEFAULT ((0)) FOR [SubmittedFlag]
GO
ALTER TABLE [Transport].[SportsAttendance] ADD  CONSTRAINT [DF_Transport_SportsAttendance_IsDeleted]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [Transport].[SportsAttendance] ADD  CONSTRAINT [DF_Transport_SportsAttendance_InsertedOn]  DEFAULT (getdate()) FOR [InsertedOn]
GO
ALTER TABLE [Transport].[StudentSportRegistration] ADD  CONSTRAINT [DF_Transport_StudentSportRegistration_IsDeleted]  DEFAULT ((0)) FOR [IsDeleted]
GO
ALTER TABLE [Transport].[StudentSportRegistration] ADD  CONSTRAINT [DF_Transport_StudentSportRegistration_InsertedOn]  DEFAULT (getdate()) FOR [InsertedOn]
GO
