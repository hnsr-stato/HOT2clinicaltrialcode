**********************************************************
* Edinburgh University - ECTU							 *
*														 *
* HOT2 Final Report 'Tables Secondary.sas'				 *
* Hannah Ensor 18/05/2021  								 *
* This 	programe outputs the secondary analysis tables	 *
* changes:												 *
*********************************************************;

/*	6.1 Requirement for haemodialysis during the week post transplant		*/
proc format;
value head

1="Requirement for haemodialysis during the week post transplant"


;
run;
ods pdf startpage=now;
title2 J=L font=arial color=darkblue height=12pt  "6.: Secondary Outcomes ";
title3 J=L font=arial color=darkblue height=12pt  "6.1: Requirement for Dialysis During the Week Post Transplantation";



proc report data=results.decrip_secondary1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.1.1: Requirement for Dialysis During the Week Post Transplantation: Descriptive Statisticis";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n (%).
#n#n
If participants had haemodialysis or peritoneal dialysis on any day in the first week post transplant they
#nwere coded as having had dialysis, if they had no haemodialysis or peritoneal dialysis they were coded as not having had dialysis #n
in the first week.#n#n

There were two participants that had missing dialysis information at day 7. Both participants had primary function prior #n
to this and therefore this missingness was ignored - as agreed in discussion with the primary investigator.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc report data=results.secondary_table1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.1.2: Requirement for Dialysis During the Week Post Transplantation: Unadjusted Logistic Regression";
	column 	Effect  OddsRatioEst LowerCL UpperCL WaldChiSq ProbChiSq  
				;

	define effect / " " center ;
	define oddsratioest/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Odds Ratio Estimate" center ;
	define LowerCL/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Lower 95% #nConfidence Limit #nfor Odds Ratio" center ;
	define UpperCL/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Upper 95% #nConfidence Limit #nfor Odds Ratio" center ;
	define WaldChiSq/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Wald Chi-Square" center ;
	define ProbChiSq/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Pr > Chi-Square" center ;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
The model is an unadjusted logistic regression with allocated treatment (active vs placebo) regressed on the binary #n
variable 'Requirement for haemodialysis during the week post transplantation'.#n#n
Odds ratios are Active treatment arm versus Placebo arm. 
 So an odds ratio will be >1.0 when the#n
odds of the outcome in the Active arm is greater than the odds in the Placebo arm. 
 Since the outcome is undesirable lower #n
odds is better, and therefore an odds ratio >1.0 represents a detrimental effect of
 allocation to the Active treatment arm.#n#n
If participants had haemodialysis or peritoneal dialysis on any day in the first week post transplant they
#nwere coded as having had dialysis, if they had no haemodialysis or peritoneal dialysis they were coded as not having had dialysis #n
in the first week.#n#n

There were two participants that had missing dialysis information at day 7. Both participants had primary function prior #n
to this and therefore this missingness was ignored - as agreed in discussion with the primary investigator.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;




/*		6.2 Days to function	*/

ods pdf startpage=now;
proc format;
value head

1="Immediate function (on day 3)"
2="Number of days to functioning graft"

;
run;

	title3 J=L font=arial color=darkblue height=12pt  "6.2: Number of Days to Functioning Graft";


proc report data=results.decrip_secondary2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.2: Number of Days to Functioning Graft: Descriptive Statistics";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n (%).
#n#n

Number of days to functioning graft which is defined as a spontaneous fall in creatinine 
#nof >=10% over a 3 day consecutive period in the first 7 days post-transplant or equivalent. 
#nThis is only true if:#n
a. percentage decrease in creatinine is cumulatively >=27.1% over a 3/7 day period, with function 
#nmeasured relative to immediate day prior to that period.
#nAND
#nb. Absence of dialysis in the 3/7 day period studied (Fall the day after dialysis is not considered function)
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;




/*		6.3 	Length of stay on index admission for transplant (the number of days in hospital
from first admission to discharge for the transplant hospitalisation only; an integer variable). */

ods pdf startpage=now;
proc format;
value head

1="Length of Stay on Index Admission for Transplant (Days) "

;
run;

	title3 J=L font=arial color=darkblue height=12pt  "6.3.: Length of Stay on Index Admission for Transplant (Days)  ";


proc report data=results.decrip_secondary3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.3.1.: Length of Stay on Index Admission for Transplant (Days): Descriptive Statistics  ";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

Length of Stay on Index Admission for Transplant (Days): #n
the number of days in hospital from eligibility date to discharge for the transplant hospitalisation only 
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=results.table_s3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.3.2.: Length of Stay on Index Admission for Transplant (Days):  Unadjusted Logistic Regression ";
	column effect	active_geometricmean placebo_geometricmean relative_diff lowercl_relativediff uppercl_relativediff
tvalue prob;
				;

	define effect/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Allocated Treatment" center ;

	define active_geometricmean/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Active #n#nEstimated#n Geometric Mean" center format=10.3;
	define placebo_geometricmean/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n#nEstimated#n Geometric Mean" center format=10.3;
	define relative_diff / "#S={ fontfamily=arial FONT_WEIGHT=bold} Estimated#nRelative Difference" center format=10.3;
	define lowercl_relativediff / "#S={ fontfamily=arial FONT_WEIGHT=bold} Lower 95% #nConfidence Limit #nfor Relative Difference" center format=10.3;
	define uppercl_relativediff/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Upper 95% #nConfidence Limit #nfor Relative Difference" center format=10.3;
	define tvalue/ "#S={ fontfamily=arial FONT_WEIGHT=bold} T-value" center format=10.3;
	define prob/ "#S={ fontfamily=arial FONT_WEIGHT=bold} P-value" center format=10.3;


/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
The model is an unadjusted linear regression with allocated treatment #n
(active vs placebo) regressed on the natural log transfomed continuous #n
variable 'Length of stay on index admission for transplant (days)'#n
(A log transformation was performed as a results of deviations from the normality assumption#n
on the original scale).#n#n
Antilog transformations of results were conducted to present these on the original scale.#n
As a result geometric means and relative geometric mean difference (the ratio Active /Placebo) are presented.#n
The relative difference will be >1.0 when the mean in the Active arm is greater than the mean in the Placebo arm. #n#n

Length of Stay on Index Admission for Transplant (Days): #n
the number of days in hospital from eligibility date to discharge for the transplant hospitalisation only 
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

/*		6.4	Serum creatinine at approximately 1 and 3 monthsf post-transplant).  */





proc format;
value head

1="Serum creatinine at approximately 1 month post-transplant"
2="Serum creatinine at approximately 3 months post-transplant. "

;
run;
ods pdf startpage=now;
title3 J=L font=arial color=darkblue height=12pt  "6.4: Serum Creatinine (Approximately 1 and 3 Months Post Transplant)";


proc report data=results.decrip_secondary4
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.1: Serum Creatinine (Approximately 1 and 3 Months Post Transplant): Descriptive Statistics";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=results.table_s4_30
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: Serum Creatinine (Approximately 1 Month Post Transplant: Unadjusted Logistic Regression";
	column effect	active_geometricmean placebo_geometricmean relative_diff lowercl_relativediff uppercl_relativediff 
tvalue prob;
;				

	define effect/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Allocated Treatment" center ;

	define active_geometricmean/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Active #n#nEstimated#n Geometric Mean" center format=10.3;
	define placebo_geometricmean/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n#nEstimated#n Geometric Mean" center format=10.3;
	define relative_diff / "#S={ fontfamily=arial FONT_WEIGHT=bold} Estimated#nRelative Difference" center format=10.3;
	define lowercl_relativediff / "#S={ fontfamily=arial FONT_WEIGHT=bold} Lower 95% #nConfidence Limit #nfor Relative Difference" center format=10.3;
	define uppercl_relativediff/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Upper 95% #nConfidence Limit #nfor Relative Difference" center format=10.3;
	define tvalue/ "#S={ fontfamily=arial FONT_WEIGHT=bold} T-value" center format=10.3;
	define prob/ "#S={ fontfamily=arial FONT_WEIGHT=bold} P-value" center format=10.3;


/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
The model is an unadjusted linear regression with allocated treatment (active vs placebo) regressed on the natural log transfomed continuous #n
variable 'Creatinine at 1 month'.#n
(A log transformation was performed as a results of deviations from the normality assumptionon the original scale).#n#n
Antilog transformations of results were conducted to present these on the original scale.#n
As a result geometric means and relative geometric mean difference (the ratio Active /Placebo) are presented.#n
The relative difference will be >1.0 when the mean in the Active arm is greater than the mean in the Placebo arm. 
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



ods pdf startpage=now;
proc report data=results.table_s4_90
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.3: Serum Creatinine (Approximately 3 Months Post Transplant: Unadjusted Logistic Regression";
	column effect	active_geometricmean placebo_geometricmean relative_diff lowercl_relativediff uppercl_relativediff
tvalue prob;
				;

	define effect/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Allocated Treatment" center ;

	define active_geometricmean/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Active #n#nEstimated#n Geometric Mean" center format=10.3;
	define placebo_geometricmean/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n#nEstimated#n Geometric Mean" center format=10.3;
	define relative_diff / "#S={ fontfamily=arial FONT_WEIGHT=bold} Estimated#nRelative Difference" center format=10.3;
	define lowercl_relativediff / "#S={ fontfamily=arial FONT_WEIGHT=bold} Lower 95% #nConfidence Limit #nfor Relative Difference" center format=10.3;
	define uppercl_relativediff/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Upper 95% #nConfidence Limit #nfor Relative Difference" center format=10.3;
	define tvalue/ "#S={ fontfamily=arial FONT_WEIGHT=bold} T-value" center format=10.3;
	define prob/ "#S={ fontfamily=arial FONT_WEIGHT=bold} P-value" center format=10.3;


/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
The model is an unadjusted linear regression with allocated treatment (active vs placebo) regressed on the natural log transfomed continuous #n
variable 'Creatinine at 3 months'.#n
(A log transformation was performed as a results of deviations from the normality assumption
on the original scale).#n#n
Antilog transformations of results were conducted to present these on the original scale.#n
As a result geometric means and relative geometric mean difference (the ratio Active /Placebo) are presented.#n
The relative difference will be >1.0 when the mean in the Active arm is greater than the mean in the Placebo arm. 
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



/*		6.4. SF-36  */

ods pdf startpage=now;
proc format;
value head

1="Bodily Pain"
2="General Health"
3="Mental Health"
4="Physical Functioning"
5="Role Emotional"
6="Role Physical"
7="Social Functioning"
8="Vitatlity"
9="SF36 PCS"
10="SF36 MCS"
;
run;

title3 J=L font=arial color=darkblue height=12pt  "6.4: SF-36";


data sf_bl_page1;
set results.sf36_bl_results;
where order<=3;
run;

data sf_bl_page2;
set results.sf36_bl_results;
where order>3 and order<=6;
run;
data sf_bl_page3;
set results.sf36_bl_results;
where order>6 and order<=8;
run;
data sf_bl_page4;
set results.sf36_bl_results;
where order>8;
run;


proc report data=sf_bl_page1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.1: SF-36 Baseline";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=sf_bl_page2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.1: SF-36 Baseline [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=sf_bl_page3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.1: SF-36 Baseline [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=sf_bl_page4
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.1: SF-36 Baseline [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc format;
value head

1="Bodily Pain"
2="General Health"
3="Mental Health"
4="Physical Functioning"
5="Role Emotional"
6="Role Physical"
7="Social Functioning"
8="Vitatlity"
9="SF36 PCS"
10="SF36 MCS"
;
run;


data SF_d7_page1; 
set results.sf36_d7_results;
where order<=3;
run;

data SF_d7_page2; 
set results.sf36_d7_results;
where order>3 & order<=6;
run;

data SF_d7_page3; 
set results.sf36_d7_results;
where order>6 & order<=8;
run;
data SF_d7_page4; 
set results.sf36_d7_results;
where order>8;
run;



proc report data=SF_d7_page1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 7";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=SF_d7_page2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 7 [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



ods pdf startpage=now;
proc report data=SF_d7_page3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 7 [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=SF_d7_page4
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 7 [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;




ods pdf startpage=now;
proc format;
value head

1="Bodily Pain"
2="General Health"
3="Mental Health"
4="Physical Functioning"
5="Role Emotional"
6="Role Physical"
7="Social Functioning"
8="Vitatlity"
9="SF36 PCS"
10="SF36 MCS"
;
run;

data sf_d90_page1;
set results.sf36_d90_results;
where order<=3;
run;
data sf_d90_page2;
set results.sf36_d90_results;
where order>3 & order<=6;
run;
data sf_d90_page3;
set results.sf36_d90_results;
where order>6 & order<=8;
run;
data sf_d90_page4;
set results.sf36_d90_results;
where order>8;
run;

proc report data=sf_d90_page1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 90";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc report data=sf_d90_page2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 90 [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc report data=sf_d90_page3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 90 [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=sf_d90_page4
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.2: SF-36 Day 90 [Cont.]";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.


";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc format;
value head


1="Change in PCS from baseline to day 7 (D7-Baseline)"
2="Change in PCS from baseline to day 90 (D90-Baseline)"
3="Change in MCS from baseline to day 7 (D7-Baseline)"
4="Change in MCS from baseline to day 90 (D90-Baseline)"

;
run;


data sf36chng_page1;
set results.change_sf36;
where order<=3;
run;
data sf36chng_page2;
set results.change_sf36;
where order=4;
run;



proc report data=sf36chng_page1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.4: SF-36 change from baseline";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc report data=sf36chng_page2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.4.4: SF-36 change from baseline";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "The answers to each question (recoded as necessary) are summed for each subject at each assessment, #n
within each of the 8 domains. If an item is missing, it was imputed as the mean of the non-missing items in #n
its domain for the purposes of calculating the domain score.#n
At least 50% of the item scores in a domain must be non-missing to calculate the domain score, otherwise the#n
domain score is set to missing.#n
The resulting score for each domain (after the imputation described above) was then standardized, to obtain values#n
ranging from 0 to 100, with higher values indicating a better quality of life. They were also standarized using 1998 US #n
population mean and standard deviations and centred to create t-scores.#n
Two overall summary measures (physical and mental component scores) were also calculated.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


/*		6.5	Biopsy-proven acute rejection during first 3 months (Y/N). */

ods pdf startpage=now;
proc format;
value head

1="Number of biopsies during first 3 months"
2="Biopsy-proven acute rejection during first 3 months"

;
run;

title3 J=L font=arial color=darkblue height=12pt  "6.5: Biopsy-proven Acute Rejection During First 3 Months.";


proc report data=results.decrip_secondary5
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.5.1.: Biopsy-proven Acute Rejection During First 3 Months: Descriptive statistics";
	column 	order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n(%).

If participants have a biopsy/biopsy-proven acute rejection (BPAR) at any point during first 3 months they
#nare coded as having biopsy/BPAR, there are two participants who have missing biopsy information at day 7 #n
but they have day 30 biopsy information and so this missing feild at day 7 is ignored in the coding. 

";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc report data=results.secondary_table5
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 6.5.2.: Biopsy-proven Acute Rejection During First 3 Months: Unadjusted Logistic Regression";
	column 	Effect  OddsRatioEst LowerCL UpperCL WaldChiSq ProbChiSq  
				;

	define effect / " " center ;
	define oddsratioest/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Odds Ratio Estimate" center ;
	define LowerCL/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Lower 95% #nConfidence Limit #nfor Odds Ratio" center ;
	define UpperCL/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Upper 95% #nConfidence Limit #nfor Odds Ratio" center ;
	define WaldChiSq/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Wald Chi-Square" center ;
	define ProbChiSq/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Pr > Chi-Square" center ;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
The model is an unadjusted logistic regression with allocated treatment (active vs placebo) regressed on the binary #n
variable 'Biopsy-proven acute rejection during first 3 months (Y/N).'.#n#n
Odds ratios are Active treatment arm versus Placebo arm. 
 So an odds ratio will be >1.0 when the#n
odds of the outcome in the Active arm is greater than the odds in the Placebo arm. 
 Since the outcome is undesirable lower #n
odds is better, and therefore an odds ratio >1.0 represents a detrimental effect of
 allocation to the Active treatment arm.#n#n
 If participants have Biopsy-proven acute rejection (BPAR) at any point during first 3 months they
#nare coded as having BPAR, there are two participants who have missing biopsy information at day 7 #n
but they have day 30 biopsy information and so this missing feild at day 7 is ignored in the coding.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


