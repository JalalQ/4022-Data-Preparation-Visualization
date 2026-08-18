/* Adapted from 19_Assignment_3_Audit.sas (Jalaluddin Qureshi, Team 19, Assignment 3, Question 1).
   Original read the raw loan portfolio via
     libname project '/global/home/gbc_jqureshi/My_Folder_JQ/Assignment_3';
     proc import datafile='/global/home/gbc_jqureshi/My_Folder_JQ/Assignment_3/LOAN_PORTFOLIO.csv' ...
   Jenner has no access to that path (or to a shipped data file - the runner
   only uploads this script's source text), so this bundle rebuilds
   work.loan_profile from a small inline sample with the same columns as the
   repo's LOAN_PORTFOLIO_Original.csv. Everything from PROC FORMAT onward is
   unchanged from the original script. */

data work.loan_profile;
	infile datalines dlm='|' missover dsd;
	length ProductID $4 DisbursedOn $20 'Actual Application Grade'n $1 Gender $1
		LiteracyLevel $2 Occupation $1 MaritalStatus $2 CreditOfficerID $10;
	input AccountID BranchID ProductID $ DisbursedOn $ 'Application Score'n
		ArrearsDays 'Actual Application Grade'n $ 'Actual Good Bad'n Gender $
		LiteracyLevel $ Occupation $ MaritalStatus $ PurposeCode DonorID
		LoanSeries CreditOfficerID $ SectorID 'Disbursement Amount'n
		InstallmentAmt ActualBalance ArrearsPer ArrearsAmount;
	datalines;
2702000100|7|LN01|December 1, 2012|30|5|B|0|M|U|O|D|1|200|1|6|78|18000|2854.34|13399.52|4|2810.68
2702000137|5|LN05|January 9, 2011|42|30|C|0|F|P|C|G|7|200|2|8|71|220000|18938.27|112966.13|0|54964.56
2702000174|5|LN01|May 18, 2012|51|5|A|0|F|N|C|P|2|204|2|10|71|30000|3954.76|8656.69|2|3037.72
2702000211|7|LN06|October 3, 2011|49|900|B|0| |PT|M| |4||2|GMAMBALA|61|220000|27315.95|75012.69|1|34248.4
2702000248|6|LN06|April 11, 2012|40|500|D|0|G|E|F| |9|204|2|AMWAKHWAWA|61|30000|4540.01|5454.55|0|2348.46
2702000285|3|LN06|November 6, 2012|53|0|D|1| |T|M| |1||1|7|71|25000|3027.25|6058.55|0|2889.37
2702000322|7|LN03|March 17, 2011|55|12|B|0|G|E|U| |1||2|GMAMBALA|61|71000|14414.5|60243.43|2|7212.71
2702000359|3|LN05|February 3, 2012|19|1300|B|0| |T|E|S|9||2|6|78|215000|23254.65|81817.1|2|17922.04
2702000396|6|LN04|April 4, 2011|19|30|A|0|F|C|C|D|4|200|1|GMAMBALA|78|50000|5949.34|26843.65|4|1775.87
2702000433|6|LN05|April 16, 2012|41|5|A|0| |P|O|W|8||1|GMAMBALA|71|215000|27413.01|188233.64|1|18031.85
2702000470|6|LN04|July 5, 2011|32|98|B|0| |T|C|D|11||1|GMAMBALA|61|75000|11099.23|21927.94|3|9894.36
2702000507|3|LN04|July 1, 2012|44|12|D|1|F|H|M|P|1||1|GMAMBALA|61|150000|22012.56|139117.26|4|10950.8
2702000544|6|LN01|March 28, 2011|53|0|B|1|M|U|F|D|10|200|2|AMWAKHWAWA|61|170000|30645.36|53518.95|3|3502.23
2702000581|7|LN03|June 15, 2011|15|98|A|0|F|T|M|M|6|200|1|AMWAKHWAWA|61|100000|19672.43|73318.59|4|36067.37
2702000618|7|LN05|November 1, 2012|21|0|C|0|M|T|E|S|5||1|GMAMBALA|78|170000|33899.33|94327.59|2|42699.1
2702000655|2|LN01|July 21, 2012|17|0|C|0|G|E|T| |12|204|1|GMAMBALA|78|30000|4691.48|25534.07|4|7054.11
2702000692|5|LN02|May 2, 2012|17|30|B|0|M|P|U|W|10||1|GMAMBALA|61|75000|6260.26|57218.1|2|22383.33
2702000729|5|LN08|December 22, 2011|32|0|A|1|M|S|F|P|8|204|2|GMAMBALA|61|170000|18196.49|67224.08|0|32499.12
2702000766|4|LN03|September 21, 2012|49|30|A|0|G|E| |S|1|200|2|8|71|75000|12365.19|42021.06|3|18899.07
2702000803|3|LN03|December 2, 2012|15|150|B|1| |D|N|U|11|200|2|7|71|71000|9679.86|25992.37|1|2493.19
2702000840|7|LN04|December 22, 2011|54|338|C|1|M|N|M|P|7||2|AMWAKHWAWA|71|170000|18686.09|89397.49|1|29449.8
2702000877|4|LN05|November 22, 2012|20|1300|B|1|F|H|E|D|1|200|2|AMWAKHWAWA|71|170000|27300.97|126906.93|3|31369.94
2702000914|3|LN02|December 21, 2011|21|1300|D|0|F|T|T|D|9|200|1|GMAMBALA|71|170000|26240.94|102515.57|2|48696.93
2702000951|5|LN05|December 27, 2012|50|98|B|1| |N|F|S|13||2|AMWAKHWAWA|71|25000|4497.41|7776.11|2|1243.05
;
run;

* missing rows with a . are categorized as "Missing Value";
proc format;
*for numeric data type;
value dot
. = 'Missing Value';

*for character data type;
value $blank
' ' = 'Blank value';
run;

* / missing also tally those field where the values are missing or blank;
title "Freq. Distribution of Categorical Datatype";
proc freq data=work.loan_profile;
	TABLES BranchID ProductID 'Actual Application Grade'n 'Actual Good Bad'n
	Gender LiteracyLevel Occupation MaritalStatus PurposeCode DonorID
	LoanSeries CreditOfficerID SectorID / missing;
	format Gender $blank. Occupation $blank. MaritalStatus $blank.
	PurposeCode dot. DonorID dot. SectorID dot.;
run;
title;

title 'Descriptive Statistics about Numeric Datatype';
proc means data=work.loan_profile;
	var 'Application Score'n ArrearsDays 'Disbursement Amount'n InstallmentAmt
	ActualBalance ArrearsPer ArrearsAmount;
run;
title;

title 'Univariate Detailed Analysis of Numeric Datatype';
proc univariate data=work.loan_profile;
	var 'Application Score'n ArrearsDays 'Disbursement Amount'n InstallmentAmt
	ActualBalance ArrearsPer ArrearsAmount;
run;
title;
