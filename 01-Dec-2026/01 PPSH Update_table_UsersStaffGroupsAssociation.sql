update UsersStaffGroupsAssociation
set AccountNo = '926010041727045',
StaffGroupsId = 15,
UpdatedById = 1,
UpdateDate = dbo.GetLocalDate(default)
where UserId = 5230
and Is_Deleted = 'N'
and SchoolId = 11