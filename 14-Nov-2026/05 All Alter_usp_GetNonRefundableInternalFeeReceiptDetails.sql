/****** Object:  StoredProcedure [dbo].[usp_GetNonRefundableInternalFeeReceiptDetails]    Script Date: 12-11-2026 11:11:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- ================================================================================================
-- Description	: Receipt details for a current-year Non-Refundable Internal Fee.
--                Returns the same three result sets as usp_GetReceiptDetails.
--                Does not read PaidInternalFeeDetailsOfNextYear.
-- ================================================================================================
ALTER PROCEDURE [dbo].[usp_GetNonRefundableInternalFeeReceiptDetails]
	@ReceiptNumber  NVARCHAR(50),
	@AcademicYearID INT
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @InternalReceiptNo INT = TRY_CAST(@ReceiptNumber AS INT);
	DECLARE @SchoolId INT,
			@AcademicYear NVARCHAR(15),
			@PaymentTypeId INT = 0,
			@IsElectronic BIT = 0,
			@TransactionID INT = 0,
			@ConcessionAmt INT = 0,
			@ReceiptMinimumDigits INT = 0,
			@OriginalStandardId INT,
			@IsPrePrimaryStandard BIT = 0,
			@YearwiseStudentID INT,
			@PendingAmount INT,
			@CreatorUserId INT,
			@UpdatedUserId INT,
			@Creator NVARCHAR(70),
			@Updator NVARCHAR(70),
			@Generator NVARCHAR(150),
			@PayableForList NVARCHAR(1000) = N'';

	DECLARE @tblPaidDetails AS TABLE
	(
		 ID         INT IDENTITY,
		 PayableFor NVARCHAR(4000),
		 Amount     INT
	);

	DECLARE @tblReceiptDeatils TABLE
	(
		 Salutation                     NVARCHAR(100),
		 StudentName                    NVARCHAR(1000),
		 Class                          NVARCHAR(200),
		 AmountPaid                     INT,
		 RollNo                         INT,
		 AmountInWords                  NVARCHAR(1000),
		 Remarks                        NVARCHAR(4000),
		 DebitOrCredit                  NVARCHAR(100),
		 PayableFor                     NVARCHAR(1000),
		 PaidDate                       SMALLDATETIME,
		 sex                            CHAR(1),
		 ConcessionAmount               INT,
		 NetBankingPaymentTransactionID INT,
		 AcademicYear                   NVARCHAR(20),
		 IsCardPayment                  BIT,
		 ChequeNumber                   NVARCHAR(100),
		 Cheque_Date                    NVARCHAR(100),
		 Bank_Name                      NVARCHAR(1000),
		 Cheque_Amount                  INT,
		 ChequeRemarks                  NVARCHAR(1000),
		 Is_PDC                         CHAR(1),
		 TPSLTransactionID              NVARCHAR(30),
		 TransactionAMT                 DECIMAL,
		 RegisterdBankName              NVARCHAR(500),
		 TransactionDateTime            NVARCHAR(100),
		 CardType                       NVARCHAR(50),
		 CardBankName                   NVARCHAR(500),
		 Swap_Number                    NVARCHAR(500),
		 Amount                         INT,
		 SchoolName                     NVARCHAR(1000),
		 Organization                   NVARCHAR(1000),
		 AdmissionFormNo                NVARCHAR(50),
		 Address                        NVARCHAR(max),
		 PhoneNo1                       NVARCHAR(30),
		 PhoneNo2                       NVARCHAR(30),
		 RegNo                          NVARCHAR(100),
		 ReceiptNumber                  NVARCHAR(50),
		 IsOnlineAdmission              BIT,
		 ICardLogo                      NVARCHAR(500),
		 ICardLogoImage                 IMAGE,
		 Generator                      NVARCHAR(100),
		 IsElectronicPayment            BIT,
		 PendingFeeMessage              NVARCHAR(500),
		 SchoolId                       INT,
		 OriginalStandardId             INT,
		 UDISENumber                    NVARCHAR(50),
		 IsJournalVoucherPayment        BIT
	);

	DECLARE @tblPaymentDetails TABLE
	(
		 ID       INT IDENTITY,
		 Number   NVARCHAR(100),
		 Date     SMALLDATETIME,
		 BankName NVARCHAR(500),
		 Amount   NVARCHAR(100),
		 Type     NVARCHAR(30),
		 Remarks  NVARCHAR(1000)
	);

	SELECT @AcademicYear = CAST(DATEPART(YEAR, Start_date) AS NVARCHAR) + N'-' + SUBSTRING(CAST(DATEPART(YEAR, Start_date) + 1 AS NVARCHAR), 3, 2),
		   @SchoolId = School_Id
	  FROM SchoolWise_Academic_Year_Master WITH (NOLOCK)
	 WHERE Is_Deleted = N'N'
	   AND Academic_Year_ID = @AcademicYearID;

	SELECT TOP 1 @PaymentTypeId = IFD.PaymentTypeId,
				 @TransactionID = ISNULL(IFD.NetBankingPaymentTransactionID, 0)
	  FROM dbo.InternalFeeDetails IFD WITH (NOLOCK)
	 WHERE IFD.ReceiptNo = @InternalReceiptNo
	   AND IFD.AcademicYearId = @AcademicYearID
	   AND IFD.SchoolId = @SchoolId
	   AND IFD.Is_Deleted = 0
	   AND IFD.IsChequeBounced = 'N'
	   AND IFD.[Debit/Credit] = N'Credit'
	 ORDER BY IFD.InternalFeeDetailsId;

	IF @PaymentTypeId = 5
		SET @IsElectronic = 1;
	IF @PaymentTypeId <> 3
		SET @TransactionID = 0;

	SELECT TOP 1 @CreatorUserId = InsertedById
	  FROM dbo.InternalFeeDetails WITH (NOLOCK)
	 WHERE ReceiptNo = @InternalReceiptNo
	   AND AcademicYearId = @AcademicYearID
	   AND SchoolId = @SchoolId
	   AND Is_Deleted = 0
	   AND InsertedById IS NOT NULL
	 ORDER BY InsertDate ASC;

	IF @CreatorUserId IS NOT NULL
		SELECT @Creator = dbo.Udf_GetReceiptGeneratorName(@CreatorUserId);

	SELECT TOP 1 @UpdatedUserId = UpdatedById
	  FROM dbo.InternalFeeDetails WITH (NOLOCK)
	 WHERE ReceiptNo = @InternalReceiptNo
	   AND AcademicYearId = @AcademicYearID
	   AND SchoolId = @SchoolId
	   AND Is_Deleted = 0
	 ORDER BY UpdateDate DESC;

	IF @UpdatedUserId IS NOT NULL
		SELECT @Updator = dbo.Udf_GetReceiptGeneratorName(@UpdatedUserId);

	IF @CreatorUserId = @UpdatedUserId
		SET @Generator = @Creator;
	ELSE IF @Creator = N'Online Fee Payment'
		SET @Generator = @Creator;
	ELSE IF @Creator IS NOT NULL AND @Updator IS NULL
		SET @Generator = @Creator;
	ELSE IF @Updator IS NOT NULL AND @Creator IS NULL
		SET @Generator = @Updator;
	ELSE
		SET @Generator = @Creator + N'<br>' + @Updator;

	SELECT @ReceiptMinimumDigits = CAST(ISNULL(Value, 0) AS INT)
	  FROM dbo.SchoolSettings SS WITH (NOLOCK)
	 WHERE SS.SchoolId = @SchoolId
	   AND SS.AcademicYearId = @AcademicYearID
	   AND SS.IsDeleted = 0
	   AND SS.Name = N'ReceiptMinimumDigits';

	SELECT @PayableForList = COALESCE(@PayableForList + N', ', N'') + IFD.Payable_For + N' (' + CONVERT(NVARCHAR(10), IFD.Amount) + N')'
	  FROM dbo.InternalFeeDetails IFD WITH (NOLOCK)
	 WHERE IFD.SchoolId = @SchoolId
	   AND IFD.AcademicYearId = @AcademicYearID
	   AND IFD.ReceiptNo = @InternalReceiptNo
	   AND IFD.Is_Deleted = 0
	   AND IFD.IsChequeBounced = 'N'
	   AND IFD.[Debit/Credit] = N'Credit'
	 GROUP BY IFD.Payable_For, IFD.Fee_Type, IFD.Amount, IFD.InternalFeeDetailsId
	 ORDER BY IFD.InternalFeeDetailsId;

	IF LEN(@PayableForList) > 1
		SET @PayableForList = SUBSTRING(@PayableForList, 3, LEN(@PayableForList));

	INSERT INTO @tblReceiptDeatils
	(
		Salutation, StudentName, Class, AmountPaid, RollNo, AmountInWords, Remarks,
		DebitOrCredit, PayableFor, PaidDate, sex, ConcessionAmount,
		NetBankingPaymentTransactionID, AcademicYear, IsCardPayment, ReceiptNumber,
		IsOnlineAdmission, Is_PDC, ChequeNumber, IsElectronicPayment,
		OriginalStandardId, IsJournalVoucherPayment
	)
	SELECT CASE
			   WHEN VWBSD.Salutation_Name = N'Miss' THEN N'<S>Master</S> /Miss'
			   ELSE N'Master / <S>Miss<S>'
		   END,
		   VWBSD.First_Name + N' ' + VWBSD.Middle_Name + N' ' + VWBSD.Last_Name,
		   STDM.Standard_Name + N' - ' + CASE
			   WHEN SchoolWise_Standard_Division_Master.DisplayNameForDivision IS NULL
				 OR SchoolWise_Standard_Division_Master.DisplayNameForDivision = N''
			   THEN DM.division_name
			   ELSE SchoolWise_Standard_Division_Master.DisplayNameForDivision
		   END,
		   SUM(IFD.Amount) - @ConcessionAmt,
		   YSD.Roll_No,
		   CASE
			   WHEN (SUM(IFD.Amount) - @ConcessionAmt) > 0
			   THEN N'Rupees ' + (SELECT [dbo].udf_ConvertNumberToText(SUM(IFD.Amount) - @ConcessionAmt)) + N'Only'
			   ELSE N'-'
		   END,
		   (SELECT TOP 1 Remark
			  FROM dbo.InternalFeeDetails WITH (NOLOCK)
			 WHERE Is_Deleted = 0
			   AND ReceiptNo = @InternalReceiptNo
			   AND AcademicYearId = @AcademicYearID
			   AND SchoolId = @SchoolId
			   AND IsChequeBounced = 'N'
			   AND [Debit/Credit] = N'Credit'
			 ORDER BY InternalFeeDetailsId),
		   IFD.[Debit/Credit],
		   @PayableForList,
		   (SELECT TOP 1 CONVERT(SMALLDATETIME, PaidDate)
			  FROM dbo.InternalFeeDetails WITH (NOLOCK)
			 WHERE Is_Deleted = 0
			   AND ReceiptNo = @InternalReceiptNo
			   AND AcademicYearId = @AcademicYearID
			   AND SchoolId = @SchoolId
			   AND IsChequeBounced = 'N'
			   AND [Debit/Credit] = N'Credit'
			 ORDER BY InternalFeeDetailsId),
		   VWBSD.Sex,
		   @ConcessionAmt,
		   @TransactionID,
		   @AcademicYear,
		   0,
		   dbo.udf_PadLeft(@ReceiptNumber, @ReceiptMinimumDigits, N'0'),
		   0,
		   N'N',
		   N'',
		   @IsElectronic,
		   STDM.Original_Standard_Id,
		   0
	  FROM dbo.InternalFeeDetails IFD WITH (NOLOCK)
	INNER JOIN dbo.YearWise_Student_Details YSD WITH (NOLOCK)
			ON YSD.Student_Id = IFD.Schoolwise_Student_Id
		   AND YSD.School_Id = IFD.SchoolId
		   AND YSD.Academic_Year_ID = IFD.AcademicYearId
	INNER JOIN dbo.vw_BaseStudentDetails VWBSD WITH (NOLOCK)
			ON YSD.Student_Id = VWBSD.SchoolWise_Student_Id
	INNER JOIN dbo.Standard_Master STDM WITH (NOLOCK)
			ON STDM.Standard_Id = YSD.Standard_Id
	INNER JOIN dbo.Division_Master DM WITH (NOLOCK)
			ON DM.Division_Id = YSD.Division_id
	INNER JOIN dbo.SchoolWise_Standard_Division_Master WITH (NOLOCK)
			ON SchoolWise_Standard_Division_Master.Standard_Id = STDM.Standard_Id
		   AND SchoolWise_Standard_Division_Master.Division_Id = DM.Division_Id
	 WHERE IFD.Is_Deleted = 0
	   AND YSD.Is_Deleted = N'N'
	   AND VWBSD.Is_Deleted = N'N'
	   AND DM.Is_Deleted = N'N'
	   AND STDM.Is_Deleted = N'N'
	   AND IFD.ReceiptNo = @InternalReceiptNo
	   AND IFD.[Debit/Credit] = N'Credit'
	   AND IFD.AcademicYearId = @AcademicYearID
	   AND IFD.SchoolId = @SchoolId
	   AND IFD.IsChequeBounced = 'N'
	 GROUP BY VWBSD.First_Name + N' ' + VWBSD.Middle_Name + N' ' + VWBSD.Last_Name,
			  STDM.Standard_Name,
			  STDM.Standard_Name + N' - ' + CASE
				  WHEN SchoolWise_Standard_Division_Master.DisplayNameForDivision IS NULL
					OR SchoolWise_Standard_Division_Master.DisplayNameForDivision = N''
				  THEN DM.division_name
				  ELSE SchoolWise_Standard_Division_Master.DisplayNameForDivision
			  END,
			  IFD.[Debit/Credit],
			  VWBSD.Sex,
			  YSD.Roll_No,
			  VWBSD.Salutation_Name,
			  STDM.Original_Standard_Id;

	SELECT @OriginalStandardId = OriginalStandardId
	  FROM @tblReceiptDeatils;

	IF @OriginalStandardId <= 4
		SET @IsPrePrimaryStandard = 1;

	UPDATE @tblReceiptDeatils
	   SET Organization = school_orgn_name,
		   SchoolName = (CASE WHEN @SchoolId = 1 AND @OriginalStandardId <= 4 THEN 'Step-In Kidz' ELSE school_name END),
		   Address = (CASE
						  WHEN SCM.Address2 <> N'' THEN SCM.Address1 + N', ' + SCM.Address2 + N', ' + City + N' - ' + pincode
						  ELSE CASE
								   WHEN SCM.Address1 <> N'' THEN SCM.Address1 + N', ' + City + N' - ' + pincode
								   ELSE N''
							   END
					  END),
		   UDISENumber = SCM.UDISENumber,
		   PhoneNo1 = phone_number,
		   PhoneNo2 = Phone_Number2,
		   RegNo = Registration_No,
		   ICardLogo = SCM.ICardLogo,
		   ICardLogoImage = SCM.Logo,
		   Generator = @Generator,
		   SchoolId = @SchoolId
	  FROM dbo.School_Master SCM
	 WHERE SCM.Is_Deleted = N'N'
	   AND SCM.School_Id = @SchoolId;

	IF @SchoolId = 169
	BEGIN
		UPDATE @tblReceiptDeatils
		   SET Address = SCM.Address1 + N', ' + City + ', ' + State_Name + N' - ' + pincode
		  FROM dbo.School_Master SCM
		 WHERE SCM.Is_Deleted = N'N'
		   AND SCM.School_Id = @SchoolId;
	END

	UPDATE @tblReceiptDeatils
	   SET AdmissionFormNo = Form_Number
	  FROM Student_Admissions
	 WHERE Receipt_Number = @ReceiptNumber
	   AND School_Id = @SchoolId;

	IF @PaymentTypeId = 2
	BEGIN
		UPDATE @tblReceiptDeatils
		   SET ChequeNumber = IFCD.ChequeNumber,
			   Cheque_Date = IFCD.ChequeDate,
			   Bank_Name = SBM.Bank_Name,
			   ChequeRemarks = IFCD.Remarks,
			   Cheque_Amount = IFCD.ChequeAmount,
			   Is_PDC = CASE WHEN IFCD.IsPDC = 1 THEN N'Y' ELSE N'N' END
		  FROM dbo.InternalFeeDetails IFD
		INNER JOIN dbo.InternalFeePDCDetails IFPD
				ON IFD.InternalFeeDetailsId = IFPD.InternalFeeId
			   AND IFD.AcademicYearId = IFPD.AcademicYearId
		INNER JOIN dbo.InternalFeeChequeDetails IFCD
				ON IFPD.PDCId = IFCD.Id
			   AND IFD.Schoolwise_Student_Id = IFCD.SchoolwiseStudentId
			   AND IFD.AcademicYearId = IFCD.AcademicYearId
		INNER JOIN dbo.Schoolwise_Bank_Master SBM
				ON IFCD.BankId = SBM.Schoolwise_Bank_Id
			   AND IFCD.SchoolId = SBM.School_Id
		 WHERE IFD.SchoolId = @SchoolId
		   AND IFD.AcademicYearId = @AcademicYearID
		   AND IFD.ReceiptNo = @InternalReceiptNo
		   AND IFD.Is_Deleted = 0
		   AND IFD.IsChequeBounced = 'N'
		   AND IFD.[Debit/Credit] = N'Credit'
		   AND IFPD.IsDeleted = 0
		   AND IFCD.IsDeleted = 0
		   AND SBM.Is_Deleted = N'N';
	END

	SELECT TOP 1 @YearwiseStudentID = YSD.YearWise_Student_Id
	  FROM dbo.YearWise_Student_Details YSD WITH (NOLOCK)
	INNER JOIN dbo.InternalFeeDetails IFD WITH (NOLOCK)
			ON YSD.Student_Id = IFD.Schoolwise_Student_Id
		   AND YSD.School_Id = IFD.SchoolId
		   AND YSD.Academic_Year_ID = IFD.AcademicYearId
	 WHERE IFD.ReceiptNo = @InternalReceiptNo
	   AND IFD.AcademicYearId = @AcademicYearID
	   AND IFD.SchoolId = @SchoolId
	   AND IFD.Is_Deleted = 0
	   AND YSD.Is_Deleted = N'N';

	SELECT @PendingAmount = Amount
	  FROM BalanceFeeDetails
	 WHERE AcademicYearId = @AcademicYearID
	   AND IsDeleted = 0
	   AND ReceiptNumber = @ReceiptNumber
	   AND StudentId = @YearwiseStudentID;

	IF @PendingAmount IS NULL OR @PendingAmount = 0
		UPDATE @tblReceiptDeatils SET PendingFeeMessage = '';
	ELSE
		UPDATE @tblReceiptDeatils
		   SET PendingFeeMessage = 'Note - Balance fee amount is Rs. ' + CAST(@PendingAmount AS NVARCHAR(10)) + '.';

	UPDATE @tblReceiptDeatils
	SET Remarks = 'Amount paid for Non Refundable Deposit (Non Refundable Deposit - Rs. '+ CAST(AmountPaid AS NVARCHAR(10))+'/-)'
	WHERE Remarks IS NULL OR Remarks  = ''

	SELECT S1.*,
		   @IsPrePrimaryStandard AS IsPrePrimaryStudent,
		   S2.RowNo,
		   ISNULL(CAST(N'' AS NVARCHAR(1000)), N'') AS AdditionalRemark
	  FROM @tblReceiptDeatils S1
	 CROSS JOIN (SELECT 1 AS RowNo) S2;

	IF @PaymentTypeId = 2
	BEGIN
		INSERT INTO @tblPaymentDetails (Number, BankName, Type, Date, Amount, Remarks)
		SELECT IFCD.ChequeNumber,
			   SBM.Bank_Name,
			   N'',
			   CONVERT(SMALLDATETIME, IFCD.ChequeDate),
			   CAST(IFCD.ChequeAmount AS NVARCHAR(100)),
			   IFCD.Remarks
		  FROM dbo.InternalFeeDetails IFD WITH (NOLOCK)
	INNER JOIN dbo.InternalFeePDCDetails IFPD WITH (NOLOCK)
			ON IFD.InternalFeeDetailsId = IFPD.InternalFeeId
		   AND IFD.AcademicYearId = IFPD.AcademicYearId
	INNER JOIN dbo.InternalFeeChequeDetails IFCD WITH (NOLOCK)
			ON IFPD.PDCId = IFCD.Id
		   AND IFD.Schoolwise_Student_Id = IFCD.SchoolwiseStudentId
		   AND IFD.AcademicYearId = IFCD.AcademicYearId
	INNER JOIN dbo.Schoolwise_Bank_Master SBM WITH (NOLOCK)
			ON IFCD.BankId = SBM.Schoolwise_Bank_Id
		   AND IFCD.SchoolId = SBM.School_Id
		 WHERE IFD.Is_Deleted = 0
		   AND IFPD.IsDeleted = 0
		   AND IFCD.IsDeleted = 0
		   AND IFD.ReceiptNo = @InternalReceiptNo
		   AND IFD.[Debit/Credit] = N'Credit'
		   AND SBM.Is_Deleted = N'N'
		   AND IFD.AcademicYearId = @AcademicYearID
		   AND IFD.SchoolId = @SchoolId
		   AND IFD.IsChequeBounced = 'N';
	END

	IF @PaymentTypeId = 5
	BEGIN
		UPDATE @tblReceiptDeatils
		   SET CardType = EPT.Type,
			   CardBankName = SBM.Bank_Name,
			   Swap_Number = IFEP.TransactionNumber,
			   Amount = IFEP.Amount,
			   IsElectronicPayment = 1
		  FROM dbo.InternalFeeElectronicPayments IFEP
	INNER JOIN dbo.InternalFeeDetails IFD
			ON IFEP.InternalFeeDetailsId = IFD.InternalFeeDetailsId
		   AND IFEP.SchoolId = IFD.SchoolId
		   AND IFEP.AcademicYearId = IFD.AcademicYearId
	INNER JOIN dbo.ElectronicPaymentTypes EPT
			ON IFEP.TypeId = EPT.Id
		   AND EPT.SchoolId = IFEP.SchoolId
	INNER JOIN dbo.Schoolwise_Bank_Master SBM
			ON IFEP.BankId = SBM.Schoolwise_Bank_Id
		   AND IFEP.SchoolId = SBM.School_Id
		 WHERE IFD.ReceiptNo = @InternalReceiptNo
		   AND IFD.Is_Deleted = 0
		   AND IFD.IsChequeBounced = 'N'
		   AND IFEP.IsDeleted = 0
		   AND IFD.AcademicYearId = @AcademicYearID
		   AND IFD.SchoolId = @SchoolId;

		INSERT INTO @tblPaymentDetails (Type, BankName, Number, Amount, Date)
		SELECT EPT.Type,
			   SBM.Bank_Name,
			   IFEP.TransactionNumber,
			   CAST(IFEP.Amount AS NVARCHAR(100)),
			   CONVERT(SMALLDATETIME, IFEP.InsertDate)
		  FROM dbo.InternalFeeElectronicPayments IFEP WITH (NOLOCK)
	INNER JOIN dbo.InternalFeeDetails IFD WITH (NOLOCK)
			ON IFEP.InternalFeeDetailsId = IFD.InternalFeeDetailsId
		   AND IFEP.SchoolId = IFD.SchoolId
		   AND IFEP.AcademicYearId = IFD.AcademicYearId
	INNER JOIN dbo.ElectronicPaymentTypes EPT WITH (NOLOCK)
			ON IFEP.TypeId = EPT.Id
		   AND EPT.SchoolId = IFEP.SchoolId
	INNER JOIN dbo.Schoolwise_Bank_Master SBM WITH (NOLOCK)
			ON IFEP.BankId = SBM.Schoolwise_Bank_Id
		   AND IFEP.SchoolId = SBM.School_Id
		 WHERE IFD.ReceiptNo = @InternalReceiptNo
		   AND IFD.Is_Deleted = 0
		   AND IFEP.IsDeleted = 0
		   AND IFD.AcademicYearId = @AcademicYearID
		   AND IFD.SchoolId = @SchoolId
		   AND IFD.IsChequeBounced = 'N';
	END

	IF @TransactionID <> 0
	BEGIN
		UPDATE @tblReceiptDeatils
		   SET TPSLTransactionID = NBPTT.TPSLTransactionID,
			   TransactionAMT = CONVERT(DECIMAL(10, 2), NBPTT.TransactionAMT),
			   RegisterdBankName = NBD.RegisterdBankName,
			   TransactionDateTime = NBPTT.TransactionDateTime,
			   NetBankingPaymentTransactionID = NBPTT.NetBankingPaymentTransactionID
		  FROM dbo.InternalFeeDetails IFD
	INNER JOIN dbo.NetBankingPaymentTransactions NBPTT
			ON IFD.NetBankingPaymentTransactionID = NBPTT.NetBankingPaymentTransactionID
	INNER JOIN dbo.NetBankingBanksDetails NBD
			ON NBPTT.TransactionBankID = NBD.RegisteredBankID
		   AND NBPTT.GatewayId = NBD.PaymentGatewayId
		 WHERE NBD.School_Id = @SchoolId
		   AND NBD.Is_Deleted = 0
		   AND NBPTT.Is_Deleted = 0
		   AND IFD.SchoolId = @SchoolId
		   AND IFD.ReceiptNo = @InternalReceiptNo
		   AND IFD.Is_Deleted = 0
		   AND IFD.AcademicYearId = @AcademicYearID;

		INSERT INTO @tblPaymentDetails (Number, Amount, BankName, Date, Type)
		SELECT NBPTT.TPSLTransactionID,
			   CAST(CONVERT(DECIMAL(10, 2), NBPTT.TransactionAMT) AS NVARCHAR(100)),
			   CASE WHEN NBPTT.TransactionBankID = 'CD' THEN 'Debit/Credit Card' ELSE NBD.RegisterdBankName END,
			   CONVERT(SMALLDATETIME, NBPTT.TransactionDateTime),
			   N''
		  FROM dbo.InternalFeeDetails IFD WITH (NOLOCK)
	INNER JOIN dbo.NetBankingPaymentTransactions NBPTT WITH (NOLOCK)
			ON IFD.NetBankingPaymentTransactionID = NBPTT.NetBankingPaymentTransactionID
	INNER JOIN dbo.NetBankingBanksDetails NBD WITH (NOLOCK)
			ON NBPTT.TransactionBankID = NBD.RegisteredBankID
		   AND NBPTT.GatewayId = NBD.PaymentGatewayId
		 WHERE NBD.School_Id = @SchoolId
		   AND NBD.Is_Deleted = 0
		   AND NBPTT.Is_Deleted = 0
		   AND IFD.SchoolId = @SchoolId
		   AND IFD.ReceiptNo = @InternalReceiptNo
		   AND IFD.Is_Deleted = 0
		   AND IFD.AcademicYearId = @AcademicYearID
		 GROUP BY NBPTT.TPSLTransactionID, NBPTT.TransactionAMT, NBPTT.TransactionBankID, NBD.RegisterdBankName, NBPTT.TransactionDateTime;
	END

	IF (SELECT COUNT(1) FROM @tblPaymentDetails) > 0
	BEGIN
		IF EXISTS
		(
			SELECT TOP 1 1
			  FROM SchoolSettings
			 WHERE SchoolId = @SchoolId
			   AND IsDeleted = 0
			   AND AcademicYearId = @AcademicYearID
			   AND Name = 'IsAaryanSchool'
			   AND LOWER(Value) = 'true'
		)
		BEGIN
			UPDATE @tblPaymentDetails
			   SET Amount = (SELECT AmountPaid FROM @tblReceiptDeatils);
		END

		SELECT * FROM @tblPaymentDetails;
	END
	ELSE
	BEGIN
		SELECT 0 ID,
			   0 Number,
			   NULL AS DATE,
			   N'' BankName,
			   N'' Amount,
			   N'' Type,
			   N'' AS Remarks;
	END

	INSERT INTO @tblPaidDetails (PayableFor, Amount)
	SELECT IFD.Fee_Type + N' (' + IFD.Payable_For + N')',
		   IFD.Amount
	  FROM dbo.InternalFeeDetails IFD WITH (NOLOCK)
	 WHERE IFD.ReceiptNo = @InternalReceiptNo
	   AND IFD.Is_Deleted = 0
	   AND IFD.IsChequeBounced = 'N'
	   AND IFD.AcademicYearId = @AcademicYearID
	   AND IFD.SchoolId = @SchoolId
	   AND IFD.[Debit/Credit] = N'Credit'
	 ORDER BY IFD.InternalFeeDetailsId;

	SELECT * FROM @tblPaidDetails;
END
