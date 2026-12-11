SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[usp_GetAllAssessmentGrades]
	@SchoolId INT,
	@AcemicYearId INT,
	@StandardId INT
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    IF @SchoolId = 71
	BEGIN
		IF @AcemicYearId >= 14 AND EXISTS
		(
			SELECT TOP 1 1
			FROM Standard_Master
			WHERE School_Id = @SchoolId
			AND academic_Year_Id = @AcemicYearId
			AND Is_Deleted = 'N'
			AND Standard_Name in ('3','4','5')
			AND Standard_Id = @StandardId
		)
		BEGIN			
			SELECT  Id,  
					 NewGradeName as Name  
			FROM  vw_AlternateObservationGradesNew
		END
		ELSE
		BEGIN
			 SELECT  Id,  
					 NewGradeName as Name  
			FROM  vw_AlternateObservationGrades
		END
	END
END
GO
