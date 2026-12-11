INSERT INTO Schoolwise_Standard_Fee_Configuration_Details
select Schoolwise_Standard_Fee_Configuration_Id,
CASE S1.Fee_Type_Id 
	WHEN 256 THEN 278
	WHEN 257 THEN 279
	WHEN 258 THEN 280
	WHEN 260 THEN 282
	ELSE 0
END AS SubTypeId,
s1.OldStudent_TotalFee,
s1.NewStudent_TotalFee,
s1.Standard_Id,
s1.School_Id,
s1.academic_Year_Id,
'N',
s1.Insert_Date,
s1.Inserted_By_id,
s1.Update_Date,
s1.Updated_By_Id
from Schoolwise_Standard_Fee_Configuration_Master s1
inner join Standard_Master sm
on s1.Standard_Id = sm.Standard_Id
where s1.academic_Year_Id = 14
and s1.Is_Deleted = 'N'
AND SM.Standard_Name IN ('Nursery','LKG','UKG','1','2','3','4','5','6','7','8','9','10')