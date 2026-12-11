update reports
set UsedVwOrUSPList = 'usp_LateFeeAmount_Report'
where report_id = 45

Update Report_Field_Selection
Set Is_Requried='Y'
Where Report_Field_Id=1009
AND Report_Field_Selection_Id=1009
AND Is_Deleted='N'