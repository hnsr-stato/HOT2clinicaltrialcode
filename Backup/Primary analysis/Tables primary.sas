**********************************************************
* Edinburgh University - ECTU							 *
*														 *
* HOT2 Final Report 'Tables primary.sas'				 *
* Hannah Ensor 	         								 *
* This 	programe outputs the primary and secondary tables*
* changes:												 *
*********************************************************;

ods pdf startpage=now;

proc format;
value head

1="Delayed Graft Function"
2="Creatinine changes#{super 1}"

;
run;

	title2 J=L font=arial color=darkblue height=12pt  "5.: Primary outcome";
	title3 J=L font=arial color=darkblue height=12pt  "5.1.: Primary analysis";
	title4 J=L font=arial color=darkblue height=12pt  "Table 5.1.1.: Primary analysis: Delayed Graft Funtion: Descriptive Statistics";
proc report data=results.decrip_primary
		list missing  nowindows CONTENTS="";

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
DFG definition: Failure of a spontaneous fall in creatinine of >10% for each 3 
consecutive day period in the first week following transplantation or equivalent.#n#n

Argument = TRUE IF - Percentage decrease in creatinine is cumulatively <27.1% over 
 each 3/7 period, relative to the immediate day prior to that period#n#n
AND these conditions are met:#n
- Absence of dialysis in the 3/7 period studied. (Fall the day after dialysis is not considered function)#n
- Primary function during or prior to the study period = FALSE
#n#n#{super 1} 
'Increased Creatinine'  =  those with higher creatinine at day 7 compared to day 0 and have DGF,
#n 
'Decrease <10% per day for 3 consecutive days' = those that did not achieve DGF but did not have 
#nincreased creatinine at day 7 vs day 0
#n'No DGF' = those that do not meet the criteria for DGF as defined above.#n#n


There were four participants who had one creatinine missing value in the week post transplant,
 three had primary function prior to the creatinine missing field #n and one had dialysis on the day of the 
 creatinine missing field.#n
Additionally, there were two participants who had missing dialysis information at day 7. Both participants 
 had primary function prior to this. #nThere were no other instances of missing data in the variables that make up the DGF coding.#n
In all cases described above the missingness was ignored - as agreed in discussion with the primary investigator.
#n#n
The SAP states: A cohort of the participants will be assessed for DGF by a blinded clinician. These are participants who #n
have DGF=0; dialysis post d0=no; and there was not at least a 27.1% decrease in creatinine at D7 vs D0. No such participants #n
in this study fell into this category. However, a blinded clinician reviewed the DGF information for all participants and confirmed #n
that the coding was correct in all cases.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc report data=results.primary_table
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 5.1.2.: Primary analysis: Delayed Graft Funtion: Unadjusted Logistic regression ";
	column 	Effect  OddsRatioEst LowerCL UpperCL WaldChiSq ProbChiSq  
				;

	define effect / "Allocated treatment" center ;
	define oddsratioest/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Odds Ratio Estimate" center ;
	define LowerCL/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Lower 95% #nConfidence Limit #nfor Odds Ratio" center ;
	define UpperCL/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Upper 95% #nConfidence Limit #nfor Odds Ratio" center ;
	define WaldChiSq/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Wald Chi-Square" center ;
	define ProbChiSq/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Pr > Chi-Square" center ;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
The model is an unadjusted logistic regression with allocated treatment (active vs placebo) regressed on the binary #n
variable DGF.#n#n
Odds ratios are Active treatment arm versus Placebo arm. 
 So an odds ratio will be >1.0 when the#n
odds of the outcome in the Active arm is greater than the odds in the Placebo arm. 
 Since the outcome is undesirable lower #n
odds is better, and therefore an odds ratio >1.0 represents a detrimental effect of
 allocation to the Active treatment arm.#n#n
DFG definition: Failure of a spontaneous fall in creatinine of >10% for each 3 
consecutive day period in the first the #n
first week following transplantation or equivalent.#n

Argument = TRUE IF - Percentage decrease in creatinine is cumulatively <27.1% over 
each 3/7 period, relative to the immediate day prior to that period#n
AND these conditions are met:#n
- Absence of dialysis in the 3/7 period studied. (Fall the day after dialysis is not considered function)#n
- Primary function during or prior to the study period = FALSE.#n#n


There were four participants who had one creatinine missing value in the week post transplant,
 three had primary function prior to the creatinine missing field #n and one had dialysis on the day of the 
 creatinine missing field.#n
Additionally, there were two participants who had missing dialysis information at day 7. Both participants 
 had primary function prior to this. #nThere were no other instances of missing data in the variables that make up the DGF coding.#n
In all cases described above the missingness was ignored - as agreed in discussion with the primary investigator.
#n#n
The SAP states: A cohort of the participants will be assessed for DGF by a blinded clinician. These are participants who #n
have DGF=0; dialysis post d0=no; and there was not at least a 27.1% decrease in creatinine at D7 vs D0. No such participants #n
in this study fell into this category. However, a blinded clinician reviewed the DGF information for all participants and confirmed #n
that the coding was correct in all cases.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;




ods pdf startpage=now;
title2 J=L font=arial color=darkblue height=12pt  "5.: Primary outcome";
title3 J=L font=arial color=darkblue height=12pt  "5.2: Subgroup analysis";


proc report data=results.primary_sub_agerec
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 5.2.1.: Subgroup analysis: Recipent Age Band: Descriptive Statistics";
	column 	 x descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;
  
	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;



		Define x /   group  "Recipient Age" order=data  ;
	Define  descrip2	/   "DGF"   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;



/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n (%).
#n#n
DFG definition: Failure of a spontaneous fall in creatinine of >10% for each 3 
consecutive day period in the first the #n
first week following transplantation or equivalent.#n#n

Argument = TRUE IF - Percentage decrease in creatinine is cumulatively <27.1% over 
each 3/7 period, relative to the immediate day prior to that period#n#n
AND these conditions are met:#n
- Absence of dialysis in the 3/7 period studied. (Fall the day after dialysis is not considered function)#n
- Primary function during or prior to the study period = FALSE
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
proc report data=results.primary_sub_agedon
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 5.2.2.: Subgroup Analysis: Donor Age Band: Descriptive Statistics";
	column 	 x descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;
  
	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;



		Define x /   group  "Donor Age" order=data  ;
	Define  descrip2	/   "DGF"   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;



/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n (%).
#n#n
DFG definition: Failure of a spontaneous fall in creatinine of >10% for each 3 
consecutive day period in the first the #n
first week following transplantation or equivalent.#n#n

Argument = TRUE IF - Percentage decrease in creatinine is cumulatively <27.1% over 
each 3/7 period, relative to the immediate day prior to that period#n#n
AND these conditions are met:#n
- Absence of dialysis in the 3/7 period studied. (Fall the day after dialysis is not considered function)#n
- Primary function during or prior to the study period = FALSE
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
proc report data=results.primary_sub_dontype
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 5.2.3: Subgroup analysis: Donor type: Descriptive Statistics";
	column 	 x descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;
  
	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;



	Define x /   group  "Donor #nType" order=data  ;
	Define  descrip2	/   "DGF"   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;



/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n (%).
#n#n
DFG definition: Failure of a spontaneous fall in creatinine of >10% for each 3 
consecutive day period in the first the #n
first week following transplantation or equivalent.#n#n

Argument = TRUE IF - Percentage decrease in creatinine is cumulatively <27.1% over 
each 3/7 period, relative to the immediate day prior to that period#n#n
AND these conditions are met:#n
- Absence of dialysis in the 3/7 period studied. (Fall the day after dialysis is not considered function)#n
- Primary function during or prior to the study period = FALSE
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



ods pdf startpage=now;
proc report data=results.primary_sub_breach
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 5.2.4: Subgroup analysis: Serious Breach: Descriptive Statistics";
	column 	 x descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;
  
	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;



	Define x /   group  "Serious #nBreach" order=data  ;
	Define  descrip2	/   "DGF"   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;



/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "
Numbers are n (%).
#n#n
DFG definition: Failure of a spontaneous fall in creatinine of >10% for each 3 
consecutive day period in the first the #n
first week following transplantation or equivalent.#n#n

Argument = TRUE IF - Percentage decrease in creatinine is cumulatively <27.1% over 
each 3/7 period, relative to the immediate day prior to that period#n#n
AND these conditions are met:#n
- Absence of dialysis in the 3/7 period studied. (Fall the day after dialysis is not considered function)#n
- Primary function during or prior to the study period = FALSE
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
