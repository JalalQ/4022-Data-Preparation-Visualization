/* Adapted from 19_Assignment_3_EDA.sas (Jalaluddin Qureshi, Team 19, Assignment 3,
   Question 3) -- "Which Branch is largest in terms of the number of customers?
   Which Branch disburses the largest average loan?" Original ran against
   project.loan_profile (built by 19_Assignment_3_Audit.sas's PROC IMPORT from a
   hardcoded libname). This bundle rebuilds a small work.loan_profile with the
   same columns as LOAN_PORTFOLIO_Original.csv (synthetic values); the PROC FREQ
   and PROC MEANS/CLASS logic is unchanged from the original. */

data work.loan_profile;
	infile datalines dlm='|' missover dsd;
	length ProductID $4 LiteracyLevel $2;
	input AccountID BranchID ProductID $ LiteracyLevel $ 'Disbursement Amount'n;
	datalines;
2702000100|7|LN01|U|18000
2702000137|5|LN05|P|220000
2702000174|5|LN01|N|30000
2702000211|7|LN06|PT|220000
2702000248|6|LN06|E|30000
2702000285|3|LN06|T|25000
2702000322|7|LN03|E|71000
2702000359|3|LN05|T|215000
2702000396|6|LN04|C|50000
2702000433|6|LN05|P|215000
2702000470|6|LN04|T|75000
2702000507|3|LN04|H|150000
2702000544|6|LN01|U|170000
2702000581|7|LN03|T|100000
2702000618|7|LN05|T|170000
2702000655|2|LN01|E|30000
2702000692|5|LN02|P|75000
2702000729|5|LN08|S|170000
2702000766|4|LN03|E|75000
2702000803|3|LN03|D|71000
2702000840|7|LN04|N|170000
2702000877|4|LN05|H|170000
;
run;

*What Literacy Level occurs most frequently?;
proc freq data=work.loan_profile;
	TABLES LiteracyLevel;
run;

*Which Branch is largest in terms of the number of customers?;
*Which Branch disburses the largest average loan?;
title "Branch with respect to number of customer/ average loan";
proc means data=work.loan_profile mean;
	class BranchID;
	var 'Disbursement Amount'n;
run;
title;
