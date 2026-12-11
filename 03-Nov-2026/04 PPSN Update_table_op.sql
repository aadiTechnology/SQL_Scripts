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
and name not in ('All About Me','Parent Feedback','Peer Feedback','Self Assessment','SOCIO-EMOTIONAL, ETHICAL LEARNING & POSITIVE LEARNING HABITS')
and name not like 'CG%'
AND SM.Is_Deleted = 'N'
and std.Is_Deleted = 'N'
and std.academic_Year_Id = 14
and sm.academic_Year_Id = 14
and OP.IsDeleted = 0

update os
set IsDeleted = 1,
	UpdateDate = dbo.GetLocalDate(default),
	UpdatedById = 1
from ObservationSkills OS
inner join Standard_Master std
on os.StandardId = std.Standard_Id
INNER JOIN Subject_Master SM
ON OS.SubjectId = SM.Subject_Id
where std.Standard_Name IN ('3','4','5')
and IsDeleted = 0
and name not in ('All About Me','Parent Feedback','Peer Feedback','Self Assessment','SOCIO-EMOTIONAL, ETHICAL LEARNING & POSITIVE LEARNING HABITS')
and name not like 'CG%'
AND SM.Is_Deleted = 'N'
and std.Is_Deleted = 'N'
and std.academic_Year_Id = 14
and sm.academic_Year_Id = 14