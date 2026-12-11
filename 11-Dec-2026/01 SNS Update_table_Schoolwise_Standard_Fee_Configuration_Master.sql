update Schoolwise_Standard_Fee_Configuration_Master
set Is_Deleted = 'Y',
	Update_Date = dbo.GetLocalDate(default),
	Updated_By_Id = 1
where academic_Year_Id = 14
and Is_Deleted = 'N'
and Inserted_By_id = 2
and convert(date,Insert_Date) = '2026-12-09'