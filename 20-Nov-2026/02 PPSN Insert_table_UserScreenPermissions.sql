--Assign Grade screen access for Class Teachers
insert into UserScreenPermissions
select 241,			
	   User_Id,
	   'N',
	    0,
		1,
		dbo.GetLocalDate(default),
		1,
		dbo.GetLocalDate(default)
from vw_BaseTeacherDetails VBTD
inner join SchoolWise_Standard_Division_Teacher_Assignment_Master SSDTAM
on VBTD.Teacher_Id = SSDTAM.Teacher_Id
inner join Standard_Master SM
on SM.Standard_Id = SSDTAM.Standard_Id
where VBTD.Is_Deleted = 'N'
and SSDTAM.Is_Deleted = 'N'
and SM.Is_Deleted = 'N'
and VBTD.academic_year_id = 14
and VBTD.School_Id = 71
and Standard_Name in ('3', '4', '5', '6', '7', '8')
and Is_ClassTeacher = 'Y'  --For class teachers
and User_Id not in (
						select DISTINCT User_Id
						from UserScreenPermissions
						where Screen_Id = 241
						and Is_Deleted = 0
					)

------------------------------------------------------------------------------------------------------------------------

--Assign Grade screen access for Subject Teachers
insert into UserScreenPermissions
select 241,			
	   User_Id,
	   'N',
	    0,
		1,
		dbo.GetLocalDate(default),
		1,
		dbo.GetLocalDate(default)
from vw_BaseTeacherDetails VBTD
inner join Teacher_Subject_Assignment TSA
on VBTD.Teacher_Id = TSA.Teacher_Id 
inner join vw_standard_division VSD
on TSA.Standard_Division_Id = VSD.SchoolWise_Standard_Division_Id
where VBTD.Is_Deleted = 'N'
and TSA.Is_Deleted = 'N'
and VBTD.academic_year_id = 14
and VBTD.School_Id = 71
and Standard_Name in ('3', '4', '5', '6', '7', '8')
and Subject_Id is not null --For Subject teacher
and User_Id not in (
						select distinct User_Id
						from UserScreenPermissions
						where Screen_Id = 241
						and Is_Deleted = 0
					)

--------------------------------------------------------------------------------------------------------------------------

--Assign Grade Result screen access for Class teachers
insert into UserScreenPermissions
select 313,			
	   User_Id,
	   'N',
	    0,
		1,
		dbo.GetLocalDate(default),
		1,
		dbo.GetLocalDate(default)
from vw_BaseTeacherDetails VBTD
inner join SchoolWise_Standard_Division_Teacher_Assignment_Master SSDTAM
on VBTD.Teacher_Id = SSDTAM.Teacher_Id
inner join Standard_Master SM
on SM.Standard_Id = SSDTAM.Standard_Id
where VBTD.Is_Deleted = 'N'
and SSDTAM.Is_Deleted = 'N'
and SM.Is_Deleted = 'N'
and VBTD.academic_year_id = 14
and VBTD.School_Id = 71
and Standard_Name in ('3', '4', '5', '6', '7', '8')
and Is_ClassTeacher = 'Y'  --For class teachers
and User_Id not in (
						select DISTINCT User_Id
						from UserScreenPermissions
						where Screen_Id = 313
						and Is_Deleted = 0
					)
