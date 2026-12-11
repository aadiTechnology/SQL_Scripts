-- =============================================================================
-- Stored Procedure : [dbo].[usp_GetIdentityCardUsers]
-- Purpose          : Consolidated list source for the "Export Identity Card"
--                    screen. Replaces the two previous list calls
--                    (usp_GetPagedStudents / usp_GetPAGEDUserList) with a single
--                    procedure that returns the TOP 100 matched records.
--
-- Result columns   : UserID, Name, Class, Designation, RollNo
--                    - Student role      -> Class populated, Designation empty
--                    - Other user roles  -> Designation populated, Class empty
--
-- Consumed by      : SchoolDAL.GetIdentityCardUsers ->
--                    SchoolController [Route("School/GetIdentityCardUsers")]
-- =============================================================================
IF EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[usp_GetIdentityCardUsers]') AND type IN (N'P', N'PC'))
    DROP PROCEDURE [dbo].[usp_GetIdentityCardUsers];
GO

CREATE PROCEDURE [dbo].[usp_GetIdentityCardUsers]
    @School_Id        INT,
    @Academic_Year_Id INT,
    @User_Role_Id     INT,
    @Standard_Id      INT          = 0,
    @Division_Id      INT          = 0,
    @Filter           NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    -- Expected result set for the Export Identity Card list.
    DECLARE @Result TABLE
    (
        UserID      INT          NULL,
        Name        NVARCHAR(500) NULL,
        Class       NVARCHAR(200) NULL,
        Designation NVARCHAR(200) NULL,
        RollNo      INT          NULL
    );

    -- =========================================================================
    -- TODO: Add the population query here.
    --       INSERT INTO @Result (UserID, Name, Class, Designation, RollNo)
    --       ... build the matched records based on @School_Id, @Academic_Year_Id,
    --           @User_Role_Id, @Standard_Id, @Division_Id and @Filter.
    --       For a student role populate Class (leave Designation NULL/empty);
    --       for other roles populate Designation (leave Class NULL/empty).
    -- =========================================================================

    --Add record in temp table.
    IF @User_Role_Id = 3
    BEGIN
        INSERT INTO @Result
        SELECT User_Id, StudentName, className, '', Roll_No
        FROM vw_BaseStudentDetails VBSD
        INNER JOIN YearWise_Student_Details YSD
        ON VBSD.SchoolWise_Student_Id = YSD.Student_Id
        INNER JOIN vw_standard_division VSD
        ON YSD.Standard_Id = VSD.Standard_Id
        AND YSD.Division_id = VSD.Division_Id
        where VBSD.School_Id = @School_Id
        AND YSD.Academic_Year_ID = @Academic_Year_Id
        AND (VSD.Standard_Id = @Standard_Id OR @Standard_Id = 0)
        AND (VSD.Division_Id = @Division_Id OR @Division_Id = 0)
        AND (StudentName like '%' + @Filter + '%' or Enrolment_Number like '%' + @Filter + '%')
        AND SchoolLeft_Date IS NULL
        AND VBSD.Is_Deleted = 'N'
        AND YSD.Is_Deleted = 'N'
        and VBSD.Photo_file_Path_Image IS NOT NULL
    END
    ELSE
    BEGIN
        IF @User_Role_Id = 2
        BEGIN
            INSERT INTO @Result
            SELECT UserId, UserName, '', Designation, 0
            FROM vw_AllPayrollUsers
            where AcademicYearId = @Academic_Year_Id
            AND UserName like '%' + @Filter + '%'
            AND Is_Deleted = 'N'
            AND UserRoleId = 2
            AND SchoolId = @School_Id
         END
         ELSE
         BEGIN
            INSERT INTO @Result
            SELECT UserId, UserName, '', Designation, 0
            FROM vw_AllPayrollUsers
            where UserName like '%' + @Filter + '%'
            AND Is_Deleted = 'N'
            AND UserRoleId = @User_Role_Id
            AND SchoolId = @School_Id
         END
    END
    
    -- Return only the top 100 matched records.
    SELECT TOP (100)
           UserID,
           Name,
           Class,
           Designation,
           RollNo
    FROM   @Result
    ORDER BY RollNo ASC, Name ASC;
END
GO

--Go
--    exec [dbo].[usp_GetIdentityCardUsers] @School_Id=N'18',@Academic_Year_Id=N'57',@User_Role_Id=N'3',@Standard_Id=N'1098',@Division_Id=N'1310',@Filter=N''
--Go 