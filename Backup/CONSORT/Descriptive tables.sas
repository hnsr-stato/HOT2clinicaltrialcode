
*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report 'Descriptive tables.sas' 			*
* Hannah Ensor 											*
* This programme codes the descriptive tables:			*
*changes: 11.10.2021 changes to text in titles and 		*
 		 footnotes as per validation					*
*********************************************************;

ods pdf startpage=now;
title1 font=arial height=12pt  "HOT2 &word. FINAL REPORT V1.0";
Title2 J=L font=arial color=darkblue height=12pt "1. Recruitment and Retention.";
Title3 J=L font=arial color=darkblue height=12pt "Table 1.1 Participant flow chart.";
ods proclabel="Table 1.1.: Participant flow - recruitment and retention."; /*This is a bookmark in the pdf*/


proc format;
value head
1= "Assessed for Eligibility"
2="Randomised"
3=" "
4="Randomised Treatment"
5="Received Intended Treatment#{super 1}"
6="Included in Primary Analysis"
7="Completion of Follow-up (or Death)"
;
run;



proc report data=results.consort_table;

	column 	order descrip2  N1 N2
				;


	define N1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} N" center ;
	define N2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} N" center ;

	Define order		/   group  " " order=data format=head.  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
*	DEFINE subtitle /   group noprint " " order=data  ;


/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "#{super 1} Allocated randomised treatment and had at least one completed infusion.#n
All participants who were randomised and had a transplant had at least one infusion. Therefore these numbers also#n
represent the efficacy population.#n#n
All participants assess for eligibiliy were eligible. #n
There is no record in the database of any participant withdrawing consent.#n#n

The Safety population: #n
Include all participants who were randomised. Participants will be  
 summarised according to treatment received. (Randomised participants #n
who did not have a transplant will be analysed as part of the safety 
 population only.)#n#n

The Efficacy population:#n
Include all participants who had a transplant. Participants will be 
 analysed in the group to which they were allocated by randomisation,#n
regardless of the intervention received. 

";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
;	
run;

ods pdf startpage=now;
Title2 J=L font=arial color=darkblue height=12pt "1. Recruitment and Retention.";
Title3 J=L font=arial color=darkblue height=12pt "Graph 1.1 Cumulative Recruitment Over Time: Safety Population";
ods proclabel="Graph 1.1.: Cumulative Recruitment Over Time: Safety Population"; /*This is a bookmark in the pdf*/
footnote;
proc sgplot data=results.graphrandomised;
xaxis type=discrete;
series x=dateofeligibilty y= actcount/ datalabel  ;
YAXIS LABEL = 'Count';
XAXIS LABEL = 'Date of Eligibilty (Month-Year)';
format dateofeligibilty mmyyd5.;
run;
footnote;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';

/*First last recruited*/

ods pdf startpage=now;


Title2 J=L font=arial color=darkblue height=12pt "1. Recruitment and Retention.";
Title3 J=L font=arial color=darkblue height=12pt "Table 1.2 Date of first and last randomisation: Safety Population.";
ods proclabel="Table 1.2 Date of first and last randomisation: Safety Population"; /*This is a bookmark in the pdf*/


proc format;
value head
1= "Date of First and Last Randomisation"

;
run;
proc report data=results.firstlast;

	column 	firstlast
				;


	define firstlast / "#S={ fontfamily=arial FONT_WEIGHT=bold} Date first and last randomisation" center ;

	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
;	
run;

ods pdf startpage=now;



Title2 J=L font=arial color=darkblue height=12pt "1. Recruitment and Retention.";
Title3 J=L font=arial color=darkblue height=12pt "Table 1.3 Number of Sites that Recruited: Safety Population.";
ods proclabel="Table 1.3 Number of Sites that Recruited: Safety Population"; /*This is a bookmark in the pdf*/


proc format;
value head
1= "Recruited"

;
run;
proc report data=results.sitesrecruit;

	column 	recruit2 Numbersitesrecruit
				;
	define Recruit2/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Site recruitment" group;
	define Numbersitesrecruit/ "#S={ fontfamily=arial FONT_WEIGHT=bold} N" center;
compute after _page_ ;
			LINE @2 "
N is the number of sites listed in the database that either did or #n
did not recruit participants. #n#n
Sites listed on the database are: Edinburgh, Glasgow, Cardiff, Cambridge, #n
Oxford, Birmingham, Manchester, Newcastle, Guys St Thomas, Leeds #n
London Royal Free, Imperial College, Plymouth, Belfast
#n#n#{super 1} The two sites that recruited are Edinburgh and Cardiff";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
;	
run;

ods pdf startpage=now;
Title2 J=L font=arial color=darkblue height=12pt "1. Recruitment and Retention.";
Title3 J=L font=arial color=darkblue height=12pt "Table 1.4 Recruitment per Site: Safety Population.";
ods proclabel="Table 1.4 Recruitment per Site: Safety Population."; /*This is a bookmark in the pdf*/


proc format;
value head
1= "Site"

;
run;
proc report data=results.site;

	column 	siteno numbersites;
				;
	define siteno/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Site"  group;
	define Numbersites/ "#S={ fontfamily=arial FONT_WEIGHT=bold} N"  ;
compute after _page_ ;
			LINE @2 "N is the number of participants recruited at a particular site";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
;	
run;


proc format;
value head

1="Age (years)"
2="Age <=50 and >50"
3="Age <65, 65 to 84, >=85"
4="Gender"
5="Ethnicity"
6="Height (m)"
7="Weight (kg)"
8="Cause of Kidney Failure"
9="Diabetes"
10="Peripheral Vascular Disease"
11="Cerebrovascular Accident/ Stroke"
12="Ischaemic Heart Disease"
13="Hypertension"
14="Urinary Tract Infection"
15="Urinary Outflow Problems"
/*16="Recipient CMV Status"
17="CMV Proph Prescribed"*/
18="Smoking Status"
19="Concomitant Medication Category (Duplicates#{super 1})"
20="Concomitant Medication Category (No Duplicates#{super 1})"
21="Mode of Dialysis"
22="Time Since Dialysis (days)"
23="Dialysis Duration (months)"
24="History of Transplant"
25="Years Since Transplant"
26="Cause of Failure"
27="HLA#{super 2}"
28="Antibodies"
29="Fluorescein Intensity (MFI)"
30="CMV Status"

;
run;

data tableEFF1_6;
set results.Baseline_efficacy;
where order<=6;
run;

ods pdf startpage=now;
title2 J=L font=arial color=darkblue height=12pt  "2. Baseline Characteristics";
title2 J=L font=arial color=darkblue height=12pt  "2.1 Efficacy population";


proc report data=tableEFF1_6
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.1.: Efficacy population: Demographics: Organ Recipient";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableEFF7;
set results.Baseline_efficacy;
where order=7;
run;

proc report data=tableEFF7
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.1.: Efficacy population: Demographics: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data tableEFF8_12;
set results.Baseline_efficacy;
where order>7 and order<=12;
run;

proc report data=tableEFF8_12
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.2.: Efficacy population: Medical History: Organ Recipient";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data tableEFF12_18;
set results.Baseline_efficacy;
where order>12 and order<=18;
run;

proc report data=tableEFF12_18
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.2.: Efficacy population: Medical History: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data tableEFF19;
set results.Baseline_efficacy;
where order=19;
run;

proc report data=tableEFF19
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.2.: Efficacy population: Medical History: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} Concomitant medications are presented with and without duplicated medications. 
#nWhere particpants are prescribed more than one medication within a category#n#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableEFF20;
set results.Baseline_efficacy;
where order=20;
run;

proc report data=tableEFF20
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.2.: Efficacy population: Medical History: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} Concomitant medications are presented with and without duplicated medications. 
#nWhere particpants are prescribed more than one medication within a category#n#n

";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableEFF21_26;
set results.Baseline_efficacy;
where order>=21 and order<26;
run;

proc report data=tableEFF21_26
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.2.: Efficacy population: Medical History: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableEFF26;
set results.Baseline_efficacy;
where order>=26;
run;

proc report data=tableEFF26
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.2.: Efficacy population: Medical History: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" efficacy_active efficacy_placebo efficacy_all)
				;

	define efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 2}HLA matching [categorical, defined in 4 levels: Level 1- 000; #n
Level 2 - 200, 210, 100, 110, 201, 101, 001, 010; #n
Level 3 - 220, 120, 211, 111, 020, 011; #n
Level 4 - 221, 121, 202, 021, 002, 102, 012, 112, 212, 022, 122, 222]#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
/*


*/

ods pdf startpage=now;
proc format;
value head
1="Age (years)"
2="Age <=50 and >50"
3="Age <65, 65 to 84, >=85"
4="Height (m)"
5="Weight (kg)"
6="Gender" 
7="Ethnicity" 
8="Cause Of Death"
9="Donor Type" 
10="NRP#{super 1}"
11="Hypertension"
12="Creatinine on Admission (É mol/L)"  
13="Creatinine on Death (É mol/L)" ;

run;

data Baseline_donor_Efficacy_demo;
set results.Baseline_donor_Efficacy;
where order<=5;
run;


proc report data=Baseline_donor_efficacy_demo
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.3.: Efficacy population: Demographics: Organ Donor";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_all/ "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n
#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data Baseline_donor_efficacy_DODC;
set results.Baseline_donor_efficacy;
where order>5 and order <=7;
run;


proc report data=Baseline_donor_efficacy_DODC
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.3.: Efficacy population: Demographics: Organ Donor [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data Baseline_donor_efficacy_MH;
set results.Baseline_donor_efficacy;
where order >7 and order<13;
run;
proc report data=Baseline_donor_efficacy_MH
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.4.: Efficacy population: Medical History: Organ Donor ";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
			#{super 1} Only recorded if donation was DCD, see above
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data Baseline_donor_efficacy_MH13;
set results.Baseline_donor_efficacy;
where order =13;
run;
proc report data=Baseline_donor_efficacy_MH13
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.4.: Efficacy population: Medical History: Organ Donor [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
			
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



ods pdf startpage=now;
proc format;
value head

1="Age band at randomisation"
2="DBD/DCD at randomisation"
3="NRP at randomisation"
4="DBD/DCD/NRP band at randomisation";
run;

proc report data=results.tableminimisation_efficacy
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.1.5.: Efficacy population: Minimisation factors at randomisation";
	column 	 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;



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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;




ods pdf startpage=now;
title2 J=L font=arial color=darkblue height=12pt  "2. Baseline Characteristics";
title2 J=L font=arial color=darkblue height=12pt  "2.2 Safety population";

proc format;
value head

1="Age (years)"
2="Age <=50 and >50"
3="Age <65, 65 to 84, >=85"
4="Gender"
5="Ethnicity"
6="Height (m)"
7="Weight (kg)"
8="Cause of Kidney Failure"
9="Diabetes"
10="Peripheral Vascular Disease"
11="Cerebrovascular Accident/ Stroke"
12="Ischaemic Heart Disease"
13="Hypertension"
14="Urinary Tract Infection"
15="Urinary Outflow Problems"
/*16="Recipient CMV Status"
17="CMV Proph Prescribed"*/
18="Smoking Status"
19="Concomitant Medication Category (Duplicates#{super 1})"
20="Concomitant Medication Category (No Duplicates)#{super 1}"
21="Mode of Dialysis"
22="Time Since Dialysis (Days)"
23="Dialysis Duration (Months)"
24="History"
25="Years Since Transplant"
26="Cause of Failure"
27="HLA"
28="Antibodies"
29="Fluorescein Intensity (MFI)"
30="CMV Status"

;
run;

data tableSAF1_6;
set results.Baseline_safety;
where order<=6;
run;

proc report data=tableSAF1_6
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.1.: Safety population: Demographics: Organ Recipient";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableSAF7;
set results.Baseline_safety;
where order=7;
run;

proc report data=tableSAF7
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.1.: Safety population: Demographics: Organ Recipient [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableSAF8_11;
set results.Baseline_safety;
where order>7 and order<=11;
run;
proc report data=tableSAF8_11
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.2.: Safety population: Medical History: Organ Recipient";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data tableSAF12_18;
set results.Baseline_safety;
where order>11 and order<=18;
run;
proc report data=tableSAF12_18
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.2.: Safety population: Medical History: Organ Recipient [Cont]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data tableSAF19;
set results.Baseline_safety;
where order=19;
run;
proc report data=tableSAF19
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.2.: Safety population: Medical History: Organ Recipient [Cont]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} Concomitant medications are presented with and without duplicated medications. 
#nWhere particpants are prescribed more than one medication within a category#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableSAF20;
set results.Baseline_safety;
where order=20;
run;
proc report data=tableSAF20
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.2.: Safety population: Medical History: Organ Recipient [Cont]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} Concomitant medications are presented with and without duplicated medications. 
#nWhere particpants are prescribed more than one medication within a category#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableSAF21_26;
set results.Baseline_safety;
where order>=21 and order<26;
run;
proc report data=tableSAF21_26
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.2.: Safety population: Medical History: Organ Recipient [Cont]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data tableSAF26p;
set results.Baseline_safety;
where order>26;
run;
proc report data=tableSAF26p
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.2.: Safety population: Medical History: Organ Recipient [Cont]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 2}HLA matching [categorical, defined in 4 levels: Level 1- 000; #n
Level 2 - 200, 210, 100, 110, 201, 101, 001, 010; #n
Level 3 - 220, 120, 211, 111, 020, 011; #n
Level 4 - 221, 121, 202, 021, 002, 102, 012, 112, 212, 022, 122, 222]#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
proc format;
value head

1="Age (years)"
2="Age <=50 and >50"
3="Age <65, 65 to 84, >=85"
4="Height (m)"
5="Weight (kg)"
6="Gender" 
7="Ethnicity" 
8="Cause Of Death"
9="Donor Type" 
10="NRP#{super 1}"
11="Hypertension"
12="Creatinine on Admission (É mol/L)"  
13="Creatinine on Death (É mol/L)" ;

run;

data Baseline_donor_safety_demo;
set results.Baseline_donor_safety;
where order<=5;
run;


proc report data=Baseline_donor_safety_demo
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.3.: Safety population: Demographics: Organ Donor ";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;

data Baseline_SODD;
set results.Baseline_donor_safety;
where order>5 and order<=7;
run;


proc report data=Baseline_SODD
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.3.: Safety population: Demographics: Organ Donor [Cont.]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;


ods pdf startpage=now;
data Baseline_donor_safety_MH;
set results.Baseline_donor_safety;
where order>7 and order<13;
run;


proc report data=Baseline_donor_safety_MH
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.4: Safety population: Medical History: Organ Donor ";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
#{super 1} Only recorded if donation was DCD, see above";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
data Baseline_donor_safety_MH2;
set results.Baseline_donor_safety;
where order=13;
run;


proc report data=Baseline_donor_safety_MH2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 2.2.4.: Safety population: Medical History: Organ Donor [Cont]";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;

ods pdf startpage=now;
proc format;
value head

1="Age band at randomisation"
2="DBD/DCD at randomisation"
3="NRP at randomisation"
4="DBD/DCD/NRP band at randomisation";
run;

proc report data=results.tableminimisation_safety
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "2.2.5: Safety populaton: Minimisation factors at randomisation";

column 	 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



ods pdf startpage=now;
	title2 J=L font=arial color=darkblue height=12pt  "3. Deviations, Violations, trial treatment details, and adherence";
title3 J=L font=arial color=darkblue height=12pt  "Table 3.1.: Deviations and violations ";

title4 J=L font=arial color=darkblue height=12pt  "Table 3.1.1.: Deviations ";




proc report data=results.deviations ;
column ParticipantNo Site PI d_received dateoccurred Description CAPA;
define participantno /"Participant No" style(column)=[cellwidth=1in];
define site/center;
define PI/center; 
define d_received/"Date Received" ;
define dateoccurred/"Date Occurred" style(column)=[cellwidth=1in];

define description/center style(column)=[cellwidth=2in];
define CAPA/"Corrective Action, Preventative Action" center style(column)=[cellwidth=2in];
compute after _page_ ;
			LINE @2 "Fields marked 'Pending' will not be changed since the database is locked
";
	endcomp;
run;

ods pdf startpage=now;
title4 J=L font=arial color=darkblue height=12pt  "Table 3.1.2.: Violations";



proc report data=results.violations ;
column ParticipantNo PI_site d_received dateoccurred Description action;
define participantno /"Participant No" style(column)=[cellwidth=1in];
define PI_site/"PI/Site"center; 
define d_received/"Date Received" ;
define dateoccurred/"Date Occurred" style(column)=[cellwidth=1in];
define description/center style(column)=[cellwidth=2in];
define action/center style(column)=[cellwidth=2in];

run;


ods pdf startpage=now;
title3  J=L font=arial color=darkblue height=12pt  "3.2 Infusion Details";
proc format;
value head

1="Infusion complete#{super 1}"
2="Total volume of all (Day One) infusions (mL)"
3="Total volume of incomplete (Day One) infusions (mL)"
4="Total volume of completed (Day One) infusions (mL)"

5="Total volume of all (Day Two) infusions (mL)"
6="Total volume of incomplete (Day Two) infusions (mL)"
7="Total volume of completed (Day Two) infusions (mL)"

;

value $headone derived_infusion=" " infusion1totalvolume="Infusion One" infusion1tv_d2="Infusion Two#{super 2}";
run;

data efficacy_inf1;
set results.infusion_efficacy;
where order=1;
run;

proc report data=efficacy_inf1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 3.2.1.: Efficacy population: Infusion details";
	column 	count descrip1 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_all/ "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
	Define descrip1		/   group noprint " " order=data  ;
	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before descrip1 / style=[fontsize=2 fontweight=bold] ;
		line @1  descrip1 $headone.;
		line @1 order head. ;
		endcomp;
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} All participants included in this table had a transplant.
#n#nReasons given for incomplete infusion on day one '20mls lost in the line' and 'problems with air in line'. One #n
reason was not provided.
#n#nReasons for incomplete infusion on day two was not recorded on the database. Reason provided by site #n
during data query process was 'poor venous access'.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data efficacy_inf2;
set results.infusion_efficacy;
where order>1 and order<=4;
run;

proc report data=efficacy_inf2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 3.2.1: Efficacy population: Infusion details: Infusion One";
	column 	count descrip1 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment#{super 1}" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_all/ "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
	Define descrip1		/   group noprint " " order=data  ;
	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before descrip1 / style=[fontsize=2 fontweight=bold] ;
		line @1  descrip1 $headone.;
		line @1 order head. ;
		endcomp;
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} All participants included in this table had a transplant.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data efficacy_inf3;
set results.infusion_efficacy;
where order>4;
run;

proc report data=efficacy_inf3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 3.2.1.: Efficacy population: Infusion details: Infusion Two";
	column 	count descrip1 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment#{super 1}" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_all/ "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
	Define descrip1		/   group noprint " " order=data  ;
	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before descrip1 / style=[fontsize=2 fontweight=bold] ;
		line @1  descrip1 $headone.;
		line @1 order head. ;
		endcomp;
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} All participants included in this table had a transplant.
#n#{super 2} Note there is one participant with missing day 2 infusion details.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;

proc format;
value head

1="Infusion complete#{super 1}"
2="Total volume of all (Day One) infusions (mL)"
3="Total volume of incomplete (Day One) infusions (mL)"
4="Total volume of completed (Day One) infusions (mL)"

5="Total volume of all (Day Two) infusions (mL)"
6="Total volume of incomplete (Day Two) infusions (mL)"
7="Total volume of completed (Day Two) infusions (mL)"

; 
run;
data safety_inf1;
set results.infusion_safety;
where order=1;
run;
proc report data=safety_inf1
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 3.2.2.: Safety population: Infusion details";
	column 	count descrip1 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
	Define descrip1		/   group noprint " " order=data  ;
	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before descrip1 / style=[fontsize=2 fontweight=bold] ;
		line @1  descrip1 $headone.;
		line @1 order head. ;
		endcomp;
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

#{super 1} Participants listed as 'Neither' did not have a transplant, 
#nall other participants had a transplant.
#n#nReasons given for incomplete infusion on day one '20mls lost in the line' and 'problems with air in line'. One #n
reason was not provided.
#n#nReasons for incomplete infusion on day two was not recorded on the database. Reason provided during by site #n
data query process was 'poor venous access'.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data safety_inf2;
set results.infusion_safety;
where order>1 and order<=4;
run;
proc report data=safety_inf2
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 3.2.2.: Safety population: Infusion details: Infusion One";
	column 	count descrip1 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
	Define descrip1		/   group noprint " " order=data  ;
	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before descrip1 / style=[fontsize=2 fontweight=bold] ;
		line @1  descrip1 $headone.;
		line @1 order head. ;
		endcomp;
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n

One participant who did not have a transplant had Total Volume day one infusion entered as 0, all others were missing.
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
data safety_inf3;
set results.infusion_safety;
where order>4;
run;
proc report data=safety_inf3
		list missing  nowindows CONTENTS="";
	title4 J=L font=arial color=darkblue height=12pt  "Table 3.2.2.: Safety population: Infusion details: Infusion two";
	column 	count descrip1 order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" safety_1 safety_2 safety_all)
				;

	define safety_1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_safety." center ;
	define safety_2 / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_safety." center ;
	define safety_All / "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_safety." center ;


	define count / " " group noprint;
	Define descrip1		/   group noprint " " order=data  ;
	Define order		/   group noprint " " order=data  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
	Define  descrip3	/   " "   left  ;

	/*This includes a seperate row with the variable header rather than needing another column*/
	compute before descrip1 / style=[fontsize=2 fontweight=bold] ;
		line @1  descrip1 $headone.;
		line @1 order head. ;
		endcomp;
	compute before order / style=[fontsize=2 fontweight=bold] ;
		line @1  ;
		line @1 order head. ;
		endcomp;

/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n


#n#{super 2} Note in addition to the four participants listed as having neither infusion 
#n there is one participant with missing day 2 infusion details.#n#n
";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;
Title3 J=L font=arial color=darkblue height=12pt "3.3 Number of participants who received the opposite treatment to that allocated. ";

ods pdf text='There were no participants who received the opposite treatment to that allocated. 
Evidence on the database suggests this is the case and the trial manager compared all of the 
database kit numbers to the external dispensing log and found no discrepancies. Email correspondence confirming this
can be found in :/TMF/9. CRF_STATS_DM/9.2 STATS/Analysis Population Agreement/RE:RE:HOT2';





ods pdf startpage=now;

title3 J=L font=arial color=darkblue height=12pt  "Table 3.4.: Safety population: Blind was Broken";



proc print noobs data=results.unblinding label;
where whenunblinded^=.;
var participantno participantid drand dunbl whounblinded ddeath &treat.;
label participantno="Participant No." 
participantid="Participant Id" drand="Date of Randomisation" 
dunbl="Date of Unblinding" whounblinded="Who Unblinded" 
ddeath="Date of Death" &treat.="Allocated Treatment";
run;

ods pdf startpage=now;
	title2 J=L font=arial color=darkblue height=12pt  "4. Surgical Procedure";


proc format;
value head

1="Warm Ischaemia Time (hrs:mins; DCD patients only)"
2="Hypothermic Machine (DCD patients only)"
3="Cold Ischaemia Time (hrs:mins; DCD and DBD patients)"
; 
run;



proc report data=results.Surgical_retrieval
		list missing  nowindows CONTENTS="";
	title3 J=L font=arial color=darkblue height=12pt  "Table 4.1.: Efficacy population: Surgical procedure: Retrieval ";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_all/ "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;
ods pdf startpage=now;


proc format;
value head

1="Dual kidney transplant "
2="Second warm ischaemia time (hrs:mins; DCD and DBD patients)"
3="Duration of surgery (hrs:mins)"
4="Minimum blood pressure (mmHg, systolic)"
5="Minimum blood pressure (mmHg, diastolic)"
6="Transfusion requirement"
; 
run;



proc report data=results.Surgical_operative
		list missing  nowindows CONTENTS="";
	title3 J=L font=arial color=darkblue height=12pt  "Table 4.2.: Efficacy population: Surgical procedure: Operative ";
	column 	count order descrip2 descrip3  ("#S={ fontfamily=arial FONT_WEIGHT=bold} Treatment" Efficacy_active Efficacy_placebo Efficacy_all)
				;

	define Efficacy_active  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Active#n N=&treatdonotstart_eff." center ;
	define Efficacy_placebo / "#S={ fontfamily=arial FONT_WEIGHT=bold} Placebo#n N=&treatstart_eff." center ;
	define Efficacy_all/ "#S={ fontfamily=arial FONT_WEIGHT=bold} All#n N=&treatmain_eff." center ;


	define count / " " group noprint;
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
			LINE @2 "Numbers are n(%) or n, mean(SD), median [Q1,Q3], Min, Max.#n#n";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;




