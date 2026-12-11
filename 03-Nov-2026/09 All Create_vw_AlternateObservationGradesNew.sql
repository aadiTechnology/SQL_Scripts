/****** Object:  View [dbo].[vw_AlternateObservationGrades]    Script Date: 13-10-2026 15:12:48 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vw_AlternateObservationGradesNew]
AS
select  1 as Id, 'Proficient' as OldGradeName,'Yes' as NewGradeName UNION
select  2 as Id, 'Progressing' as OldGradeName,'Sometimes' as NewGradeName UNION
select  3 as Id, 'Beginner' as OldGradeName,'No' as NewGradeName
GO


