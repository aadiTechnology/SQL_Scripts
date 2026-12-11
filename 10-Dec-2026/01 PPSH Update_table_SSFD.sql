Update SSFD
Set NetBankingPaymentTransactionID=0
from Schoolwise_Student_Fee_Details SSFD
where NetBankingPaymentTransactionID=65305
and School_Id=11
and Academic_Year_Id=15
and Is_Deleted='Y'
AND Student_Id=28201
AND Schoolwise_Student_Fee_Id IN(423699,423700)


Update SSFD
Set NetBankingPaymentTransactionID=65305
   ,Is_Deleted='N'
   ,Paid_Date='2026-09-28 18:55:56.000'
   ,Is_Completed=0
from Schoolwise_Student_Fee_Details SSFD
where NetBankingPaymentTransactionID=65414
and School_Id=11
and Academic_Year_Id=15
and Is_Deleted='Y'
AND Student_Id=26735
AND Schoolwise_Student_Fee_Id IN(423920,423921,423922)

UPDATE NPT
SET TransactionStatus = 'Y'
FROM NetBankingPaymentTransactions NPT
WHERE NetBankingPaymentTransactionID = 65305
  AND Is_Deleted = 0
