--Select * from [Schoolwise_Standard_Fee_Configuration_Master]

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
( Fee_Type_Id, OldStudent_TotalFee, NewStudent_TotalFee,  Standard_Id,
    School_Id, academic_Year_Id, Is_Deleted, Insert_Date, Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    3000,
    3000,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('Nursery','LKG','UKG','1','2','3','4','5','6','7','8','9','10')
)sm
WHERE SFTC.Fee_Type = 'Software Development Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122

GO

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
( Fee_Type_Id, OldStudent_TotalFee, NewStudent_TotalFee,  Standard_Id,
    School_Id, academic_Year_Id, Is_Deleted, Insert_Date, Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    3000,
    3000,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('Nursery','LKG','UKG','1','2','3','4','5','6','7','8','9','10')
)sm
WHERE SFTC.Fee_Type = 'E - Campus Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
(
    Fee_Type_Id,
    OldStudent_TotalFee,
    NewStudent_TotalFee,
    Standard_Id,
    School_Id,
    academic_Year_Id,
    Is_Deleted,
    Insert_Date,
    Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    24000,
    24000,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('Nursery', 'LKG', 'UKG')
)sm
WHERE SFTC.Fee_Type = 'School Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
(
    Fee_Type_Id,
    OldStudent_TotalFee,
    NewStudent_TotalFee,
    Standard_Id,
    School_Id,
    academic_Year_Id,
    Is_Deleted,
    Insert_Date,
    Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    22000,
    22000,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('1','2','3','4')
)sm
WHERE SFTC.Fee_Type = 'School Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
(
    Fee_Type_Id,
    OldStudent_TotalFee,
    NewStudent_TotalFee,
    Standard_Id,
    School_Id,
    academic_Year_Id,
    Is_Deleted,
    Insert_Date,
    Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    4600,
    4600,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('1','2','3','4','5','6','7','8','9','10')
)sm
WHERE SFTC.Fee_Type = 'Mess Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122
GO

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
(
    Fee_Type_Id,
    OldStudent_TotalFee,
    NewStudent_TotalFee,
    Standard_Id,
    School_Id,
    academic_Year_Id,
    Is_Deleted,
    Insert_Date,
    Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    23000,
    23000,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('5','6','7')
)sm
WHERE SFTC.Fee_Type = 'School Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122

INSERT INTO [dbo].[Schoolwise_Standard_Fee_Configuration_Master]
(
    Fee_Type_Id,
    OldStudent_TotalFee,
    NewStudent_TotalFee,
    Standard_Id,
    School_Id,
    academic_Year_Id,
    Is_Deleted,
    Insert_Date,
    Inserted_By_id
)
SELECT
    SFTC.Fee_Type_Id,
    26000,
    26000,
    SM.Standard_Id,
    122,
    14,
    'N',
    dbo.GetLocalDate(default),
    2
FROM Schoolwise_Fee_Type_Configuration SFTC
CROSS JOIN 
(
    select Standard_Id
    from Standard_Master SM
    where School_Id = 122
    and academic_Year_Id = 14
    and Is_Deleted = 'N'
    AND SM.Standard_Name IN ('8','9','10')
)sm
WHERE SFTC.Fee_Type = 'School Fees'
AND SFTC.Academic_Year_Id = 14
AND SFTC.Is_Deleted = 'N'
AND SFTC.School_Id = 122

Update RSC
Set Charges =11550
from RolewiseStopCharges RSC
Inner JOin Transport.StopMaster SM
On RSC.StopId=Sm.StopId
where AcademicYearId=14
AND StopName='City (PP)'
AND RoleId=3

Update RSC
Set Charges =21750
from RolewiseStopCharges RSC
Inner JOin Transport.StopMaster SM
On RSC.StopId=Sm.StopId
where AcademicYearId=14
AND StopName='Hupari (PP)'
AND RoleId=3


Update RSC
Set Charges =17250
from RolewiseStopCharges RSC
Inner JOin Transport.StopMaster SM
On RSC.StopId=Sm.StopId
where AcademicYearId=14
AND StopName='Outside City (PP)'
AND RoleId=3


Update RSC
Set Charges =7700
from RolewiseStopCharges RSC
Inner JOin Transport.StopMaster SM
On RSC.StopId=Sm.StopId
where AcademicYearId=14
AND StopName='City'
AND RoleId=3


Update RSC
Set Charges =14500
from RolewiseStopCharges RSC
Inner JOin Transport.StopMaster SM
On RSC.StopId=Sm.StopId
where AcademicYearId=14
AND StopName='Hupari'
AND RoleId=3


Update RSC
Set Charges =11500
from RolewiseStopCharges RSC
Inner JOin Transport.StopMaster SM
On RSC.StopId=Sm.StopId
where AcademicYearId=14
AND StopName='Outside City'
AND RoleId=3


