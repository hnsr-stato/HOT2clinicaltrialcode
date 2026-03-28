*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report 'Consort.sas' 					*
* Hannah Ensor 27/04/2021 								*
* This programme sorts the data for consort table *
* changes:												*
*********************************************************;


proc tabulate data=rawdata.eligibilitychecklist;
class visitid;
table visitid;
run;


proc tabulate data=rawdata.eligibilityconfirm;
class visitid;
table visitid;
run;


/*	47				*/
/*	Ineligible =0 	*/

proc report data=derived.consort out=one;
column ("" visitid);
	define visitid /analysis N 'Assessed for eligibility' ;
run;

data one;
set one;
order=1;
subtitle=.;
N1=cats(visitid);
N2="";
descrip2="";
keep N1 N2 subtitle order descrip2;
run;


data progress;
set derived.consort;
x=index(LOWCASE(other_reason), LOWCASE("Transplant")) ;
if x=0 then x=index(LOWCASE(other_reason), LOWCASE("kidney")) ;
if x>0 and &treat.^=. then  notransplant_randomised=1;
if x>0 and &treat.=. then  notransplant_notrandomised=1;
xx=index(LOWCASE(other_reason), LOWCASE("temperatures")) ;
if xx>0 then temperature=1;
ddeath=datepart(DATE_of_death);
drand=datepart(whenrandomised);
if DATE_of_death^=. and &treat.^=. and ddeath<=drand+90 then death_withinFU=1;
if DATE_of_death^=. and &treat.^=. and ddeath>drand+90 then death_outwithFU=1;

if infusion1complete=1 and (infusion1complete_d2=2 or infusion1complete_d2=.) then infusion_status="Day1 only";
if infusion1complete_d2=1 and (infusion1complete=2 or infusion1complete=.) then infusion_status="Day2 only";
if infusion1complete=1 and infusion1complete_d2=1 then infusion_status="Both";
if (infusion1complete_d2=2 or infusion1complete_d2=.) and (infusion1complete=2 or infusion1complete=.) 
then infusion_status="Neither";


keep participantid &treat. &treat. notransplant_randomised notransplant_notrandomised 
temperature other_reason death_withinFU death_outwithFU
infusion1complete infusion1complete_d2 infusion_status completed30dFU completed90dFU ;
run;

proc report data=progress out=two_comp;
column ("" &treat. notransplant_notrandomised temperature );
	define  &treat. /analysis N  ;
	define  notransplant_notrandomised /analysis N  ;
    define  temperature /analysis N  ;

run;

data two;
set two_comp;
order=2;
subtitle=.;
N1= cats(&treat.);
N2="";
descrip2="";
keep N1 N2 subtitle order descrip2;
run;


data two2;
set two_comp;

order=2;
subtitle=.;
N1= cats(notransplant_notrandomised );
N2="";
descrip2="No transplant (decision pre-randomisation)";
keep N1 N2 subtitle order descrip2;
run;

data two3;
set two_comp;
order=2;
subtitle=.;
N1= cats(temperature) ;
N2="";
descrip2="Issue with drug storage";
keep N1 N2 subtitle order descrip2;
run;


data treatmentlabels;
INPUT  N1 $ 1-12 N2 $ 13-49;
CARDS;
Active (HA) Placebo (Sodium Chloride)
;
run;

data treatmentlabels;
set treatmentlabels;
order=3;
descrip2="";
run;




proc tabulate data=progress out=three_comp;
	class &treat. ;
	table &treat.;

run;

data three_comp;
set three_comp;
keep &treat. N;
format &treat. Treatments.;
run;

proc transpose data=three_comp out=three;
ID &treat.;
var N;
run;


data three;
set three;
order=4;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="(Safety population)";
keep N1 N2 subtitle order descrip2;
run;



proc tabulate data=progress out=four_comp missing;
where infusion_status^="Neither";
class &treat.;
	table &treat.;

run;

data four_comp;
set four_comp;
where &treat. ^=.; 
keep &treat. N;
format &treat. Treatments.;
run;

proc transpose data=four_comp out=four;
ID &treat.;
var N;
run;

data four;
set four;
order=5;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="(Efficacy population)";
keep N1 N2 subtitle order descrip2;
run;




proc tabulate data=progress out=five_comp missing;
	class &treat. notransplant_randomised;
	table &treat., notransplant_randomised ;

run;


data five_comp;
set five_comp;
where notransplant_randomised^=.;
keep &treat. N;
format &treat. Treatments.;
run;

proc transpose data=five_comp out=five;
ID &treat.;
var N;
run;

data five;
set five;
order=5;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="No transplant (decision post randomisation)";
keep N1 N2 subtitle order descrip2;
run;



data efficacy2;
set &efficacy.;
if derived_dgf^=. then primary=1;
else primary=0;
run;


proc tabulate data=efficacy2 out=inc_primary;
	class &treat. primary;
	table &treat., primary;
	format &treat. Treatments.;
run;



proc transpose data=inc_primary out=primary_1;
ID &treat.;
var N;
run;

data primary_1;
set primary_1;
order=6;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="";

keep N1 N2 order descrip2 subtitle;
run;


proc tabulate data=progress out=seven_comp;
	class &treat. completed30dFU;
	table &treat., completed30dFU;
	format &treat. Treatments.;
run;


proc transpose data=seven_comp out=seven_1;
ID &treat.;
var N;
run;

data seven_1;
set seven_1;
order=7;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="Completed 30 day follow-up";

keep N1 N2 order descrip2 subtitle;
run;


proc tabulate data=progress out=seven_comp;
	class &treat. completed90dFU;
	table &treat., completed90dFU;
	format &treat. Treatments.;
run;


proc transpose data=seven_comp out=seven_2;
ID &treat.;
var N;
run;

data seven_2;
set seven_2;
order=7;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="Completed 90 day follow-up";

keep N1 N2 order descrip2 subtitle;
run;

proc tabulate data=progress out=seven_comp;
	class &treat. death_withinFU;
	table &treat., death_withinFU;
	format &treat. Treatments.;
run;


proc transpose data=seven_comp out=seven_3;
ID &treat.;
var N;
run;

data seven_3;
set seven_3;
order=7;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="Deceased during trial";

keep N1 N2 order descrip2 subtitle;
run;

proc tabulate data=progress out=seven_comp;
	class &treat. death_outwithFU;
	table &treat., death_outwithFU;
	format &treat. Treatments.;
run;


proc transpose data=seven_comp out=seven_4;
ID &treat.;
var N;
run;

data seven_4;
set seven_4;
order=7;
subtitle=.;
N1=cats(Active_HA_);
N2=cats(Placebo_Sodium_Chloride_);
descrip2="Deceased after 90 day follow up";

keep N1 N2 order descrip2 subtitle;
run;





data results.consort_table;
length descrip2 $200  N2 $200 ;
	set one two two2 two3 treatmentlabels three four five primary_1 seven_1 seven_2 seven_3 seven_4;
subtitle="";
keep order descrip2 N1 N2 subtitle;
if N1=. and order>=6  then N1="0";

run;






/*	Recruitment graph	*/
data  EligibilityConfirm;
set derived.consort;
where &treat.^=.;
dateofeligibilty=datepart(EligibilityConfirmDate);
run;



proc sort data=EligibilityConfirm;
by dateofeligibilty;
run;


data results.graphrandomised; 
set EligibilityConfirm;

by participantid;
  retain actcount 0;
  if first.participantid then actcount= actcount+ 1;
run;




/*Date first and last randomisation*/


proc sql;
create table want as
select min(whenrandomised) as start1 format=datetime., 
max(whenrandomised) as finish1 format=datetime.
from derived.consort;
quit;

data results.firstlast;
set want;
start=datepart(start1);
finish=datepart(finish1);
Firstlast=cats(put(start,date9.),"-", put(finish,date9.));
keep firstlast;
run;




/*Site info*/

proc tabulate data=derived.consort out=temp;
where whenrandomised^=.;
class siteno;
table siteno;
format siteno site.;
run;

data results.site;
set temp;
rename N=Numbersites;
run;

data temp2;
merge temp rawdata.site;
by siteno;
run;

data temp3;
set temp2;
if N^=. then recruit=1;
if N=. then recruit=2;
run;

proc tabulate data=temp3 out=temp4;
class recruit;
table recruit;
format recruit masterlistyn.;
run;

data results.sitesrecruit;
set temp4;
rename N=Numbersitesrecruit;
if recruit=1 then recruit2="Yes#{super 1}";
if recruit=2 then recruit2="No";
run;

proc print data=rawdata.site noobs;
var sitename;run;
