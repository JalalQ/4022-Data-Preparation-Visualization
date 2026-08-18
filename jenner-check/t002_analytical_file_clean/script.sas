/* Adapted from 19_Assignment_3_Analytical_File.sas (Jalaluddin Qureshi, Team 19,
   Assignment 3, Question 2). Original read work.loan_profile from
     libname project '/global/home/gbc_jqureshi/My_Folder_JQ/Assignment_3';
   and exported the cleaned file to a hardcoded path with PROC EXPORT. Jenner has
   no access to that path (and the runner uploads script text only, no data
   files), so this bundle rebuilds loan_profile from a small inline sample with
   the same columns as LOAN_PORTFOLIO_Original.csv, and exports to a relative
   ./output/ path instead. Every PROC FORMAT value list, the DATA step field
   renames/drops/formats, the five derived-variable formulas, and the outlier
   filters are copied unchanged from the original. */

data work.loan_profile;
	infile datalines dlm='|' missover dsd;
	length ProductID $4 DisbursedOnChar $9 'Actual Application Grade'n $1 Gender $1
		LiteracyLevel $2 Occupation $1 MaritalStatus $2 CreditOfficerID $10;
	input AccountID BranchID ProductID $ DisbursedOnChar $ 'Application Score'n
		ArrearsDays 'Actual Application Grade'n $ 'Actual Good Bad'n Gender $
		LiteracyLevel $ Occupation $ MaritalStatus $ PurposeCode DonorID
		LoanSeries CreditOfficerID $ SectorID 'Disbursement Amount'n
		InstallmentAmt ActualBalance ArrearsPer ArrearsAmount;
	/* DisbursedOn is read as text then converted, sidestepping an informat-in-list-input
	   field-alignment issue seen with "input ... DisbursedOn date9. <more vars>" on the
	   live Jenner engine; filed as a Jenner regression test, kept out of this PR. */
	DisbursedOn = input(DisbursedOnChar, date9.);
	format DisbursedOn date9.;
	drop DisbursedOnChar;
	datalines;
2702000100|7|LN01|01DEC2012|30|5|B|0|M|U|O|D|1|200|1|6|78|18000|2854.34|13399.52|4|2810.68
2702000137|5|LN05|09JAN2011|42|30|C|0|F|P|C|G|7|200|2|8|71|220000|18938.27|112966.13|0|54964.56
2702000174|5|LN01|18MAY2012|51|5|A|0|F|N|C|P|2|204|2|10|71|30000|3954.76|8656.69|2|3037.72
2702000211|7|LN06|03OCT2011|49|900|B|0| |PT|M| |4|.|2|GMAMBALA|61|220000|27315.95|75012.69|1|34248.4
2702000248|6|LN06|11APR2012|40|500|D|0|G|E|F| |9|204|2|AMWAKHWAWA|61|30000|4540.01|5454.55|0|2348.46
2702000285|3|LN06|06NOV2012|53|0|D|1| |T|M| |1|.|1|7|71|25000|3027.25|6058.55|0|2889.37
2702000322|7|LN03|17MAR2011|55|12|B|0|G|E|U| |1|.|2|GMAMBALA|61|71000|14414.5|60243.43|2|7212.71
2702000359|3|LN05|03FEB2012|19|1300|B|0| |T|E|S|9|.|2|6|78|215000|23254.65|81817.1|2|17922.04
2702000396|6|LN04|04APR2011|19|30|A|0|F|C|C|D|4|200|1|GMAMBALA|78|50000|5949.34|26843.65|4|1775.87
2702000433|6|LN05|16APR2012|41|5|A|0| |P|O|W|8|.|1|GMAMBALA|71|215000|27413.01|188233.64|1|18031.85
2702000470|6|LN04|05JUL2011|32|98|B|0| |T|C|D|11|.|1|GMAMBALA|61|75000|11099.23|21927.94|3|9894.36
2702000507|3|LN04|01JUL2012|44|12|D|1|F|H|M|P|1|.|1|GMAMBALA|61|150000|22012.56|139117.26|4|10950.8
2702000544|6|LN01|28MAR2011|53|0|B|1|M|U|F|D|10|200|2|AMWAKHWAWA|61|170000|30645.36|53518.95|3|3502.23
2702000581|7|LN03|15JUN2011|15|98|A|0|F|T|M|M|6|200|1|AMWAKHWAWA|61|100000|19672.43|73318.59|4|36067.37
2702000618|7|LN05|01NOV2012|21|0|C|0|M|T|E|S|5|.|1|GMAMBALA|78|170000|33899.33|94327.59|2|42699.1
2702000655|2|LN01|21JUL2012|17|0|C|0|G|E|T| |12|204|1|GMAMBALA|78|30000|4691.48|25534.07|4|7054.11
2702000692|5|LN02|02MAY2012|17|30|B|0|M|P|U|W|10|.|1|GMAMBALA|61|75000|6260.26|57218.1|2|22383.33
2702000729|5|LN08|22DEC2011|32|0|A|1|M|S|F|P|8|204|2|GMAMBALA|61|170000|18196.49|67224.08|0|32499.12
2702000766|4|LN03|21SEP2012|49|30|A|0|G|E| |S|1|200|2|8|71|75000|12365.19|42021.06|3|18899.07
2702000803|3|LN03|02DEC2012|15|150|B|1| |D|N|U|11|200|2|7|71|71000|9679.86|25992.37|1|2493.19
2702000840|7|LN04|22DEC2011|54|338|C|1|M|N|M|P|7|.|2|AMWAKHWAWA|71|170000|18686.09|89397.49|1|29449.8
2702000877|4|LN05|22NOV2012|20|1300|B|1|F|H|E|D|1|200|2|AMWAKHWAWA|71|170000|27300.97|126906.93|3|31369.94
2702000914|3|LN02|21DEC2011|21|1300|D|0|F|T|T|D|9|200|1|GMAMBALA|71|170000|26240.94|102515.57|2|48696.93
2702000951|5|LN05|27DEC2012|50|98|B|1| |N|F|S|13|.|2|AMWAKHWAWA|71|25000|4497.41|7776.11|2|1243.05
;
run;

* proc format is used so that data elements are clearly labelled and identified
* redundant fields are removed and merged, so that the total number of values in
* a categorical datatype is minimized for easier analysis;
proc format;
	value $sex 'M'='Male' 'F'='Female' 'G'='Group' ' '='Group';

	value branch 2='Mandala' 3='Kawale' 4='Mzuzu' 5='Blantrye' 6='Salima' 7='Mchinji';

	value $ProductID 'LN01'='Group Business Loan'
					'LN02'='Individual Business Loan'
					'LN03'='Loan to purchase Shares'
					'LN04'='Emergency Loan'
					'LN05'='Farming Loan'
					'LN06'='Woman Loan'
					'LN08'='Payroll Secured Loan';

	value $ApplicationGrade 'A'='Best Quality'
					'B'='Good Quality'
					'C'='Average Quality'
					'D'='Poor Quality';

	value Internal 1='Good account' 0='Bad account';

	* N and O are merged. C, PT, T, and U are merged, and so on.
	The total number of categories is minimized from 11 to 5;
	value $education 'X'='Not Specified'
					 'D'='Not Specified'
					 'H'='Not Specified'
					 'N'='No Formal Education'
					 'O'='No Formal Education'
					 'P'='Primary'
					 'E'='Primary'
					 'C'='Tertiary'
					 'PT'='Tertiary'
					 'T'='Tertiary'
					 'U'='Tertiary'
					 'S'='Secondary';

	*Now I have reduced the number of categories from 11 to  7;
	value $profession 'PR'='Employee'
					  'E' ='Employee'
					  'PRO'='Civil Servants'
					  'B'='Business-person'
					  'T'='Business-person'
					  'M'='Business-person'
					  'C'='Civil Servants'
					  'F'='Farmer'
					  'N'='Unemployed'
					  ' '='Other'
					  'O'='Other'
					  'U'='Other';

	value $marital 'D'='Divorced'
				   'G'='Group'
				   'M'='Married'
				   'S'='Single'
				   'P'='Not Specified'
				   'U'='Not Specified'
				   ' '='Not Specified'
				   'W'='Widow/er'
				   'WI'='Widow/er';

	value purpose 1='For Business'
				  5='For Business'
				  11='For Business'
				  4='Bills Payment'
				  6='Bills Payment'
				  8='Bills Payment'
				  9='Bills Payment'
				  12='Bills Payment'
				  2='Real Estate'
				  3='Real Estate'
				  7='Real Estate'
				  10='Real Estate'
				  .='Other'
				  13='Other';
run;

*File name where the data is output is clean data;
data work.loans_clean;

	* Chaning the length of different variables i) to save memory, and
	ii) increase length where needed, e.g. for ProductID.;
	length AccountID 8 Branch 8 ProductID $25 'Application Score'n 3
			ArrearsDays 5 'Actual Application Grade'n $10 LiteracyLevel $20;

	*Some of the variables are being renamed to give them a more meaningful name;
	set work.loan_profile (rename= (BranchID=Branch
									'Actual Good Bad'n=Internal_Indicator
									PurposeCode=Purpose)); *The input file;

	* Either no information about the variable is available or a "bad loan" is
	* independent of the variable. Hence these variables are dropped.;
	DROP AccountID CreditOfficerID SectorID DonorID LoanSeries;

	*for balance and amount values the variable is formatted to currency;
	format
	Internal_Indicator Internal.
	'Actual Application Grade'n $ApplicationGrade.
	ProductID $ProductID.
	Gender $sex.
	Branch branch.
	LiteracyLevel $education.
	Occupation $Profession.
	MaritalStatus $marital.
	Purpose purpose.
	DonorID 3.
	LoanSeries 2.
	'Disbursement Amount'n Dollar8.
	ActualBalance Dollar8.
	ArrearsAmount Dollar8.
	InstallmentAmt Dollar8.
	;

	/* ******************************* */
	/* Removing Extreme Outliers       */
	/* ******************************* */

	if 'Disbursement Amount'n >310000 then delete;

	else if InstallmentAmt >49170 then delete;

	else if ActualBalance >172104 then delete;

	else if ArrearsAmount >464179 then delete;

	else if ArrearsDays >1248 then delete;

	/* ******************************* */
	/* New variables asked in Question */
	/* ******************************* */

	/*July 31, 2012 is subtracted from DisbursedOn date which gives time diff in seconds.
	It is then divided by 86400 (24hr/day * 60mins/hr * 60sec/min) */
	'Days on File'n= (input('31JUL12:00:00:00'dt,DTDate.) - DisbursedOn)/86400;

	if 'Application Score'n >40 then 'Credit Grade'n="A";
	else if 'Application Score'n >30 =<40 then 'Credit Grade'n="B";
	else if 'Application Score'n >20 =<30 then 'Credit Grade'n="C";
	else if 'Application Score'n =<20 then 'Credit Grade'n="D";

	/* ******************************* */
	/* Five new variables defined 	   */
	/* ******************************* */

	format RatioPendingAmount 6.2 RatioInstallment 6.2 Arrears_Delay_Amount 6.2
			RatioArrearsday 6.2 ArrearsDayRank $11.;

	* Variable#1 ;
	RatioPendingAmount=(ArrearsAmount/'Disbursement Amount'n)*100;

	* Variable#2 ;
	RatioInstallment=(InstallmentAmt/ 'Disbursement Amount'n)*100;

	* Variable#3 ;
	Arrears_Delay_Amount = (ActualBalance/'Disbursement Amount'n) * (ArrearsDays/365) *100;

	* Variable#4 ;
	RatioArrearsDay = (ArrearsDays/'Days on File'n)*100;

	* Variable#5 ;
	If ArrearsDays lt 35 then ArrearsDayRank='Low Risk';
	Else if ArrearsDays ge 35 and ArrearsDays lt 338 then ArrearsDayRank='Medium Risk';
	Else if ArrearsDays ge 338 then ArrearsDayRank='High Risk';

run;

proc print data=work.loans_clean(obs=10);
	title 'Sample of loans_clean (first 10 rows)';
run;
title;

proc contents data=work.loans_clean;
	title 'The Contents of loans_clean';
run;
title;
