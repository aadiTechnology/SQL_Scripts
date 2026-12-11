Update OP
Set IsDeleted=1
    ,UpdatedById=1
    ,UpdateDate=dbo.GetLocalDate(default)
FROM ObservationSkills OS
  Inner join ObservationParameters Op
  On OP.SkillId=OS.Id
INNER JOIN Standard_Master SM
    ON OS.StandardId = SM.Standard_Id
Inner JOin Subject_Master SAM
ON SAM.Subject_Id=OS.SubjectId
WHERE OS.AcademicYearId = 14
  AND OS.SchoolId = 71
  AND OS.IsDeleted = 0
  AND SM.Standard_Name IN ('4','5')
  AND SM.Is_Deleted = 'N'
  AND OP.IsDeleted=0
  AND SAM.Is_Deleted='N'



Update OS
Set IsDeleted=1
    ,UpdatedById=1
    ,UpdateDate=dbo.GetLocalDate(default)
    FROM ObservationSkills OS
INNER JOIN Standard_Master SM
    ON OS.StandardId = SM.Standard_Id
Inner JOin Subject_Master SAM
ON SAM.Subject_Id=OS.SubjectId
WHERE OS.AcademicYearId = 14
  AND OS.SchoolId = 71
  AND OS.IsDeleted = 0
  AND SM.Standard_Name IN ('4','5')
  AND SM.Is_Deleted = 'N'
    AND SAM.Is_Deleted='N'






INSERT INTO ObservationSkills
(
    Name, OriginalSkillId, DisplayOnReport, SortOrder,
    StandardId, SubjectId, SchoolId, AcademicYearId,
    IsDeleted, InsertedById, InsertDate, UpdatedById, UpdateDate
)
SELECT
    OS.Name,
    OS.OriginalSkillId,
    OS.DisplayOnReport,
    OS.SortOrder,
    SM4.Standard_Id,
    OS.SubjectId,
    OS.SchoolId,
    OS.AcademicYearId,
    0,
    OS.InsertedById,
    dbo.GetLocalDate(default),
    OS.UpdatedById,
    OS.UpdateDate
FROM ObservationSkills OS
INNER JOIN Standard_Master SM3
    ON OS.StandardId = SM3.Standard_Id
INNER JOIN Standard_Master SM4
    ON SM4.Standard_Name = '4'
    AND SM4.Academic_Year_Id = 14
    AND SM4.School_Id = 71
    AND SM4.Is_Deleted = 'N'
WHERE OS.AcademicYearId = 14
  AND OS.SchoolId = 71
  AND OS.IsDeleted = 0
  AND SM3.Standard_Name = '3'
  AND SM3.Is_Deleted = 'N'
  AND NOT EXISTS
  (
      SELECT 1
      FROM ObservationSkills Existing
      WHERE Existing.Name = OS.Name
        AND Existing.OriginalSkillId = OS.OriginalSkillId
        AND Existing.StandardId = SM4.Standard_Id
        AND Existing.SubjectId = OS.SubjectId
        AND Existing.SchoolId = 71
        AND Existing.AcademicYearId = 14
        AND Existing.IsDeleted = 0
  );




  INSERT INTO ObservationParameters
(   Parameter,
    SkillId,
    SortOrder,
    IsSubmitted,
    ControlTypeId,
    SchoolId,
    AcademicYearId,
    IsDeleted,
    InsertedById,
    InsertDate,
    UpdatedById,
    UpdateDate
)
SELECT
    OP.Parameter,
    OS4.Id,
    OP.SortOrder,
    OP.IsSubmitted,
    OP.ControlTypeId,
    OP.SchoolId,
    OP.AcademicYearId,
    0,
    OP.InsertedById,
    dbo.GetLocalDate(DEFAULT),
    OP.UpdatedById,
    OP.UpdateDate
FROM ObservationSkills OS3
INNER JOIN ObservationParameters OP
    ON OP.SkillId = OS3.Id
INNER JOIN Standard_Master SM3
    ON SM3.Standard_Id = OS3.StandardId
INNER JOIN Standard_Master SM4
    ON SM4.Standard_Name = '4'
    AND SM4.Academic_Year_Id = 14
    AND SM4.School_Id = 71
    AND SM4.Is_Deleted = 'N'
INNER JOIN ObservationSkills OS4
    ON OS4.Name = OS3.Name
    AND OS4.SubjectId = OS3.SubjectId
    AND (
        OS4.OriginalSkillId = OS3.OriginalSkillId
        OR (OS4.OriginalSkillId IS NULL AND OS3.OriginalSkillId IS NULL)
    )
    AND OS4.StandardId = SM4.Standard_Id
    AND OS4.SchoolId = 71
    AND OS4.AcademicYearId = 14
    AND OS4.IsDeleted = 0
WHERE OS3.SchoolId = 71
    AND OS3.AcademicYearId = 14
    AND OS3.IsDeleted = 0
    AND SM3.Standard_Name = '3'
    AND SM3.Is_Deleted = 'N'
    AND OP.IsDeleted = 0
    AND NOT EXISTS
    (
        SELECT 1
        FROM ObservationParameters Existing
        WHERE Existing.SkillId = OS4.Id
          AND Existing.Parameter = OP.Parameter
          AND Existing.IsDeleted = 0
    );

  ------===============================5 std======================================

  INSERT INTO ObservationSkills
(
    Name, OriginalSkillId, DisplayOnReport, SortOrder,
    StandardId, SubjectId, SchoolId, AcademicYearId,
    IsDeleted, InsertedById, InsertDate, UpdatedById, UpdateDate
)
SELECT
    OS.Name,
    OS.OriginalSkillId,
    OS.DisplayOnReport,
    OS.SortOrder,
    SM4.Standard_Id,
    OS.SubjectId,
    OS.SchoolId,
    OS.AcademicYearId,
    0,
    OS.InsertedById,
    dbo.GetLocalDate(default),
    OS.UpdatedById,
    OS.UpdateDate
FROM ObservationSkills OS
INNER JOIN Standard_Master SM3
    ON OS.StandardId = SM3.Standard_Id
INNER JOIN Standard_Master SM4
    ON SM4.Standard_Name = '5'
    AND SM4.Academic_Year_Id = 14
    AND SM4.School_Id = 71
    AND SM4.Is_Deleted = 'N'
WHERE OS.AcademicYearId = 14
  AND OS.SchoolId = 71
  AND OS.IsDeleted = 0
  AND SM3.Standard_Name = '3'
  AND SM3.Is_Deleted = 'N'
  AND NOT EXISTS
  (
      SELECT 1
      FROM ObservationSkills Existing
      WHERE Existing.Name = OS.Name
        AND Existing.OriginalSkillId = OS.OriginalSkillId
        AND Existing.StandardId = SM4.Standard_Id
        AND Existing.SubjectId = OS.SubjectId
        AND Existing.SchoolId = 71
        AND Existing.AcademicYearId = 14
        AND Existing.IsDeleted = 0
  );




  INSERT INTO ObservationParameters
(   Parameter,
    SkillId,
    SortOrder,
    IsSubmitted,
    ControlTypeId,
    SchoolId,
    AcademicYearId,
    IsDeleted,
    InsertedById,
    InsertDate,
    UpdatedById,
    UpdateDate
)
SELECT
    OP.Parameter,
    OS4.Id,
    OP.SortOrder,
    OP.IsSubmitted,
    OP.ControlTypeId,
    OP.SchoolId,
    OP.AcademicYearId,
    0,
    OP.InsertedById,
    dbo.GetLocalDate(DEFAULT),
    OP.UpdatedById,
    OP.UpdateDate
FROM ObservationSkills OS3
INNER JOIN ObservationParameters OP
    ON OP.SkillId = OS3.Id
INNER JOIN Standard_Master SM3
    ON SM3.Standard_Id = OS3.StandardId
INNER JOIN Standard_Master SM4
    ON SM4.Standard_Name = '5'
    AND SM4.Academic_Year_Id = 14
    AND SM4.School_Id = 71
    AND SM4.Is_Deleted = 'N'
INNER JOIN ObservationSkills OS4
    ON OS4.Name = OS3.Name
    AND OS4.SubjectId = OS3.SubjectId
    AND (
        OS4.OriginalSkillId = OS3.OriginalSkillId
        OR (OS4.OriginalSkillId IS NULL AND OS3.OriginalSkillId IS NULL)
    )
    AND OS4.StandardId = SM4.Standard_Id
    AND OS4.SchoolId = 71
    AND OS4.AcademicYearId = 14
    AND OS4.IsDeleted = 0
WHERE OS3.SchoolId = 71
    AND OS3.AcademicYearId = 14
    AND OS3.IsDeleted = 0
    AND SM3.Standard_Name = '3'
    AND SM3.Is_Deleted = 'N'
    AND OP.IsDeleted = 0
    AND NOT EXISTS
    (
        SELECT 1
        FROM ObservationParameters Existing
        WHERE Existing.SkillId = OS4.Id
          AND Existing.Parameter = OP.Parameter
          AND Existing.IsDeleted = 0
    );