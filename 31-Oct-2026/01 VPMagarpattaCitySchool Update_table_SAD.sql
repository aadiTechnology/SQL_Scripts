Update SAD
   set    Is_Deleted='Y'
          ,Update_Date=dbo.GetLocalDate(default)
		  ,Updated_By_Id=2
FROM SchoolWise_Attendance_Details SAD
WHERE SAD.Is_Deleted = 'N'
AND SAD.School_Id=166
AND SAD.Academic_Year_Id=4
AND Standard_Division_Id=142
AND Convert (date,Attendance_Date) IN('2026-04-03','2026-04-04','2026-04-05','2026-06-10')