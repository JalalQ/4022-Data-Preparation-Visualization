/* Adapted from 19_Assignment_3_EDA.sas (Jalaluddin Qureshi, Team 19, Assignment 3,
   Question 3) -- the PROC TABULATE block that cross-tabs ArrearsAmount/ArrearsDays
   summary stats by ProductID. Original ran against project.loans_clean (built by
   19_Assignment_3_Analytical_File.sas from a hardcoded libname). This bundle
   rebuilds a small work.loans_clean with the same shape (synthetic values); the
   TABLE statement is unchanged from the original. */

data work.loans_clean;
	infile datalines dlm='|' missover dsd;
	length ProductID $4 Gender $1 MaritalStatus $10 Occupation $20;
	input AccountID BranchID ProductID $ ArrearsDays Gender $ MaritalStatus $
		Occupation $ DisbursementAmount ActualBalance ArrearsAmount Internal_Indicator;
	datalines;
3000001|4|LN02|98|M|Married|Unemployed|25000|9935.11|345.74|0
3000002|2|LN01|98|F|Married|Civil Servants|25000|14337.37|508.49|0
3000003|3|LN06|900|M|Widow/er|Employee|50000|4712.68|2427.41|0
3000004|4|LN04|5|M|Divorced|Unemployed|170000|37687.31|13151.37|0
3000005|4|LN01|338|M|Married|Unemployed|50000|26079.69|8320.26|0
3000006|4|LN04|500|F|Divorced|Business-person|50000|40233.03|16873.6|0
3000007|3|LN01|500|F|Widow/er|Business-person|215000|102424.38|37423.35|0
3000008|2|LN01|338|F|Single|Business-person|30000|28098.2|7109.38|0
3000009|7|LN01|1847|F|Divorced|Other|71000|43640.25|15184.06|0
3000010|5|LN01|0|F|Widow/er|Other|170000|18997.5|8334.12|1
3000011|7|LN05|900|F|Divorced|Other|75000|66951.62|13939.54|0
3000012|5|LN03|5|M|Widow/er|Employee|50000|38991.07|3025.87|0
3000013|5|LN04|150|M|Single|Farmer|75000|42897.59|22737.02|1
3000014|6|LN03|1300|F|Divorced|Other|75000|71988.35|6518.73|0
3000015|3|LN02|12|M|Married|Farmer|150000|33483.86|5664.08|0
3000016|5|LN05|55|F|Single|Other|129000|122899.95|48297.21|0
3000017|5|LN08|900|F|Widow/er|Farmer|75000|11127.02|4234.65|0
3000018|2|LN02|0|M|Widow/er|Civil Servants|25000|9326.27|294.2|0
3000019|6|LN02|338|M|Divorced|Unemployed|18000|2102.4|262.32|1
3000020|3|LN06|30|F|Divorced|Farmer|25000|3989.65|1168.33|1
3000021|5|LN04|30|M|Single|Employee|215000|80733.37|12824.83|0
3000022|6|LN01|12|F|Single|Other|129000|118478.57|53894.22|1
;
run;

*PROC TABULATE;
proc tabulate data=work.loans_clean;
class ProductID;
var ArrearsAmount ArrearsDays;
table(ArrearsAmount ArrearsDays)*(N MEAN STD MIN MAX), ProductID ALL; run;
