DECLARE @SchoolId INT = 71,
        @AcademicYearId INT = 14

BEGIN TRANSACTION
BEGIN TRY

DECLARE @tempObservationTable TABLE
(
    SubjectName NVARCHAR(200),
    ObservationSkill NVARCHAR(500),
    ObservationParameter NVARCHAR(500),
    SortOrder INT,
    SKillSortOrder INT
)

-- =============================================
-- ENGLISH
-- =============================================

INSERT INTO @tempObservationTable
(
    SubjectName,
    ObservationSkill,
    ObservationParameter,
    SortOrder,
    SKillSortOrder
)
VALUES
(N'Sanskrit',
 N'CG 1 Develops fluency in reading and the ability to read with comprehension.',
 N'C1.1 Develops phonological awareness further by blending phonemes/ syllables into words and segmenting words into phonemes/ syllables.',
 1, 1),

(N'Sanskrit',
 N'CG 1 Develops fluency in reading and the ability to read with comprehension.',
 N'C1.2 Examines the basic structure of the text and recognizes words and sentences in print and basic punctuation marks.',
 2, 1),

(N'Sanskrit',
 N'CG 1 Develops fluency in reading and the ability to read with comprehension.',
 N'C1.3 Comprehends the meaning of stories, poems, and story posters.',
 3, 1),

(N'Sanskrit',
 N'CG 2 Develops a wide range of vocabulary in various contexts and through different sources.',
 N'C2.1 Discusses meanings of words and develops vocabulary by listening to and reading a variety of texts or other content areas.',
 1, 2)


-- =============================================
-- Get StandardId for Standard 5
-- =============================================

DECLARE @StandardId INT

SELECT @StandardId = Standard_Id
FROM Standard_Master
WHERE Standard_Name = N'5'
  AND School_Id = @SchoolId
  AND academic_Year_Id = @AcademicYearId
  AND Is_Deleted = 'N'


-- =============================================
-- Step 1: Insert Skills into ObservationSkills
-- =============================================

;WITH DistinctSkills AS
(
    SELECT
        t.SubjectName,
        t.ObservationSkill,
        SkillSortOrder
    FROM @tempObservationTable t
    GROUP BY
        t.SubjectName,
        t.ObservationSkill,
        SkillSortOrder
)

INSERT INTO ObservationSkills
(
    [Name],
    [OriginalSkillId],
    [DisplayOnReport],
    [SortOrder],
    [StandardId],
    [SubjectId],
    [SchoolId],
    [AcademicYearId],
    [IsDeleted],
    [InsertedById],
    [InsertDate],
    [UpdatedById],
    [UpdateDate]
)
SELECT
    ds.ObservationSkill,
    NULL,
    1,
    ds.SkillSortOrder,
    @StandardId,
    sm.Subject_Id,
    @SchoolId,
    @AcademicYearId,
    0,
    1,
    dbo.getlocaldate(default),
    NULL,
    NULL
FROM DistinctSkills ds
INNER JOIN Subject_Master sm
    ON sm.Subject_Name = ds.SubjectName
    AND sm.School_Id = @SchoolId
    AND sm.academic_Year_Id = @AcademicYearId
    AND sm.Is_Deleted = 'N'
WHERE NOT EXISTS
(
    SELECT 1
    FROM ObservationSkills os
    WHERE os.[Name] = ds.ObservationSkill
      AND os.StandardId = @StandardId
      AND os.SubjectId = sm.Subject_Id
      AND os.SchoolId = @SchoolId
      AND os.AcademicYearId = @AcademicYearId
      AND os.IsDeleted = 0
)


-- =============================================
-- Step 2: Insert Parameters into ObservationParameters
-- =============================================

INSERT INTO ObservationParameters
(
    [Parameter],
    [SkillId],
    [SortOrder],
    [IsSubmitted],
    [ControlTypeId],
    [SchoolId],
    [AcademicYearId],
    [IsDeleted],
    [InsertedById],
    [InsertDate],
    [UpdatedById],
    [UpdateDate]
)
SELECT
    t.ObservationParameter,
    os.Id,
    t.SortOrder,
    1,
    1,
    @SchoolId,
    @AcademicYearId,
    0,
    1,
    dbo.getlocaldate(default),
    NULL,
    NULL
FROM @tempObservationTable t
INNER JOIN Subject_Master sm
    ON sm.Subject_Name = t.SubjectName
    AND sm.School_Id = @SchoolId
    AND sm.academic_Year_Id = @AcademicYearId
    AND sm.Is_Deleted = 'N'
INNER JOIN ObservationSkills os
    ON os.[Name] = t.ObservationSkill
    AND os.StandardId = @StandardId
    AND os.SubjectId = sm.Subject_Id
    AND os.SchoolId = @SchoolId
    AND os.AcademicYearId = @AcademicYearId
    AND os.IsDeleted = 0
WHERE NOT EXISTS
(
    SELECT 1
    FROM ObservationParameters op
    WHERE op.[Parameter] = t.ObservationParameter
      AND op.SkillId = os.Id
      AND op.SchoolId = @SchoolId
      AND op.AcademicYearId = @AcademicYearId
      AND op.IsDeleted = 0
)

COMMIT TRANSACTION

END TRY
BEGIN CATCH

    PRINT ERROR_MESSAGE()
    ROLLBACK TRANSACTION

END CATCH

