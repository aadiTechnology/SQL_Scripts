update op
set IsDeleted = 1,
	UpdateDate = dbo.GetLocalDate(default),
	UpdatedById = 1
from ObservationSkills OS
inner join Standard_Master std
on os.StandardId = std.Standard_Id
INNER JOIN Subject_Master SM
ON OS.SubjectId = SM.Subject_Id
inner join ObservationParameters OP
on os.Id = op.SkillId
where std.Standard_Name IN ('3','4','5')
and os.IsDeleted = 0
AND SM.Is_Deleted = 'N'
and std.Is_Deleted = 'N'
and std.academic_Year_Id = 14
and sm.academic_Year_Id = 14
and OP.IsDeleted = 0
and convert(date, op.InsertDate) < '2026-05-01'