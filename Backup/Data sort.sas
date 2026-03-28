********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report 'data sort.sas' 					*
* Hannah Ensor 26/04/2021 								*
* This programme sorts the data for use					*
* changes: 12.10.21 warmischemictime coding was incorrect, 
and added pregnancy table to HOT2 dataset so that only 
those in safety population reported. Changes made to pass validation*
*********************************************************;

/*	Content	 */
/*
Consort dataset
Main dataset
DERIVED VARIABLES
*/

/*Consort dataset*/

proc sort data=rawdata.changeofstatus;
by participantid;
run;



data drugadministration1;
set rawdata.drugadministration;
where visitid=15;
keep participantid infusion1totalvolume infusion1complete infusion1stoppedother;
run;

data drugadministration2;
set rawdata.drugadministration;
where visitid=20;
keep participantid infusion1totalvolume infusion1complete infusion1stoppedother;
rename infusion1totalvolume=infusion1totalvolume_d2 infusion1complete=infusion1complete_d2 
infusion1stoppedother=infusion1stoppedother_d2;
label infusion1totalvolume=infusion1tv_d2 infusion1complete=infusion1complete_d2 
infusion1stoppedother=infusion1stoppedother_d2;
run;


data drugadmin;
merge drugadministration1 drugadministration2;
by participantid;
run;


data visit100;
set rawdata.visitadmin;
where visitid=100;
completed30dFU=1;
keep participantid completed30dFU;
run;
data visit110;
set rawdata.visitadmin;
where visitid=110;
completed90dFU=1;
keep participantid completed90dFU;
run;



data derived.consort;
merge rawdata.subjectrandomisationdata rawdata.eligibilityconfirm rawdata.changeofstatus drugadmin rawdata.participant
visit100 visit110
;
by participantid;
run;


/*	Main dataset		*/

proc sort data=rawdata.unblindings;
by participantid;run;

data pregnancy;
set rawdata.pregnancytest;
drop visitid;
run;


data HOT2;
merge rawdata.subjectrandomisationdata rawdata.RecipientDetails rawdata.medicalhistory rawdata.smokinghistory
 rawdata.dialysisdetails rawdata.renaltransplanthistory rawdata.tissuetyping rawdata.donordetails
 rawdata.operativedetails rawdata.retrievaldetails rawdata.hospitaldischarge rawdata.participantidentifiers
 rawdata.participant rawdata.informedconsent rawdata.eligibilityconfirm rawdata.unblindings rawdata.changeofstatus
 pregnancy
;
by participantid;
run;

data drugadministration1;
set rawdata.drugadministration;
where visitid=15;
keep participantid infusion1totalvolume infusion1complete infusion1stoppedother;
run;

data drugadministration2;
set rawdata.drugadministration;
where visitid=20;
keep participantid infusion1totalvolume infusion1complete infusion1stoppedother;
rename infusion1totalvolume=infusion1tv_d2 infusion1complete=infusion1complete_d2 
infusion1stoppedother=infusion1stoppedother_d2;
label infusion1totalvolume=infusion1tv_d2 infusion1complete=infusion1complete_d2 
infusion1stoppedother=infusion1stoppedother_d2;
run;


data drugadmin;
merge drugadministration1 drugadministration2;
by participantid;
run;

data HOT2;
merge HOT2 drugadmin;
by participantid;
run;



/*	Transposing data to change it from long to wide	*/

data posttransplantdialysis;
set rawdata.posttransplantdialysis;
run;

proc sort data=posttransplantdialysis;
by participantid visitid;
run;

proc transpose data=posttransplantdialysis out=posttransplantdialysis2 prefix=Dialysis_;
by participantid;
var dialysisdetails;
id visitid;
format dialysisdetails masterlistdialysisdetails. visitid masterlistvisit.;
run;

data posttransplantdialysis2 ;
set  posttransplantdialysis2 ;
drop _name_ _label_;
run;

data laboratoryresults2;
set rawdata.laboratoryresults;
run;

proc sort data=laboratoryresults2;
by participantid visitid;
run;

proc transpose data=laboratoryresults2 out=laboratoryresults prefix=Creatinine_;
by participantid;
var creatinine;
id visitid;
format visitid masterlistvisit.;
run;

data laboratoryresults;
set  laboratoryresults;
drop _name_ _label_;
rename Creatinine_Day_0_Post_Randomisat=Creatinine_day_0;
run;


data biopsydetails2;
set rawdata.biopsydetails;
run;

proc sort data=biopsydetails2;
by participantid visitid;
run;

proc transpose data=biopsydetails2 out=biopsydetails prefix=biopsyvisit_;
by participantid;
var biopsyyn;
id visitid;
run;


proc transpose data=biopsydetails2 out=bpardetails prefix=bparvisit_;
by participantid;
var EvidenceBPAR;
id visitid;
run;

data biopsydetails;
set  biopsydetails;
drop _name_ _label_;
run;

data bpardetails;
set  bpardetails;
drop _name_ _label_;
run;
/*
data sf36;
set rawdata.sf36;

array recode_1 {6} response1 response2 response6 response8 response11b response11d;
do i = 1 to 6;
if recode_1{i} = 1 then recode_1{i}=100;
if recode_1{i} = 2 then recode_1{i}=75;
if recode_1{i} = 3 then recode_1{i}=50;
if recode_1{i} = 4 then recode_1{i}=25;
if recode_1{i} = 5 then recode_1{i}=0;
end;

array recode_2 {10} response3a--response3j; 
do i =1 to 10;
if recode_2{i} = 1 then recode_2{i}=0;
if recode_2{i} = 2 then recode_2{i}=50;
if recode_2{i} = 3 then recode_2{i}=100;
end;

array recode_3 {7} response4a--response5c; 
do i =1 to 7;
if recode_3{i} = 1 then recode_3{i}=0;
if recode_3{i} = 2 then recode_3{i}=100;
end;


array recode_4 {5} response7 response9a response9d response9e response9h ;
do i = 1 to 5;
if recode_4{i} = 1 then recode_4{i}=100;
if recode_4{i} = 2 then recode_4{i}=80;
if recode_4{i} = 3 then recode_4{i}=60;
if recode_4{i} = 4 then recode_4{i}=40;
if recode_4{i} = 5 then recode_4{i}=20;
if recode_4{i} = 6 then recode_4{i}=0;
end;

array recode_5 {5} response9b response9c response9f response9g response9i ;
do i = 1 to 5;
if recode_5{i} = 1 then recode_5{i}=0;
if recode_5{i} = 2 then recode_5{i}=20;
if recode_5{i} = 3 then recode_5{i}=40;
if recode_5{i} = 4 then recode_5{i}=60;
if recode_5{i} = 5 then recode_5{i}=80;
if recode_5{i} = 6 then recode_5{i}=100;
end;


array recode_6 {3} response10 response11a response11c ;
do i = 1 to 3;
if recode_6{i} = 1 then recode_6{i}=0;
if recode_6{i} = 2 then recode_6{i}=25;
if recode_6{i} = 3 then recode_6{i}=50;
if recode_6{i} = 4 then recode_6{i}=75;
if recode_6{i} = 5 then recode_6{i}=100;
end;

pct_misspf=nmiss(of Response3a--Response3j)/10;
pct_missrf = nmiss(of Response4a Response4b Response4c Response4d)/4;
pct_miss_re=nmiss( of Response5a Response5b Response5c)/3;
pct_miss_energy=nmiss( of Response9a Response9e Response9g Response9i)/4;
pct_miss_MH=nmiss( of Response9b Response9c Response9d Response9f Response9h)/5;
pct_miss_SF=nmiss( of Response6 Response10)/2;
pct_miss_pain=nmiss( of Response7 Response8)/2;
pct_miss_gh=nmiss( of Response1 Response11a Response11b Response11c Response11d )/5;

/*
if pct_misspf>0.5 then PhysicalFunction=.; 
else PhysicalFunction=	sum(Response3a,Response3b,
	Response3c ,Response3d ,Response3e ,Response3f,
	Response3g ,Response3h ,Response3i ,Response3j)/nmiss(of Response3a--Response3j);

if pct_missrf >0.5 then RoleFunc=.; 
else do;
if pct_missrf^=0 then mean_nm_RoleFunc=sum(Response4a, Response4b ,Response4c ,Response4d)/
nmiss(of Response4a Response4b Response4c Response4d);
end;


if pct_miss_re>0.5 then RoleEmot=.;
else do;
if pct_missre^=0 then mean_nm_RoleEmot=		(Response5a +Response5b +Response5c)/
nmiss( of Response5a Response5b Response5c);

array miss_re {3} Response5a Response5b Response5c;
do i = 1 to 3;
if pct_miss_re^=0 and miss_re{i}=. then miss_re{i}=mean_nm_RoleEmot;
end;
RoleEmot=		(Response5a +Response5b +Response5c);
end;

if pct_miss_energy>0.5 then Energy=	.;
else Energy=		(Response9a +  Response9e +Response9g+Response9i);

if pct_miss_MH>0.5 then MenHealth=.;
else MenHealth=		(Response9b+Response9c+Response9d+Response9f+Response9h);

if pct_miss_SF>0.5 then SocialFunction=.;
else SocialFunction=	(Response6+Response10);

if pct_miss_pain>0.5 then Pain=.;
else Pain=			(Response7+ Response8);

if pct_miss_gh>0.5 then GenHealth=.;

else GenHealth=		(Response1+Response11a +Response11b +Response11c +Response11d);

physcial_health=	PhysicalFunction+RoleFunc+Pain+GenHealth;
mental_health=		Energy+SocialFunction+RoleEmot+MenHealth;


run;
*/
             
     
data sf36_bl;

set rawdata.sf36;
where visitid=5;
rename Response1=SF36_1_5 Response2=SF36_2_5 Response3a=SF36_3a_5 Response3b=SF36_3b_5
Response3c=SF36_3c_5 Response3d=SF36_3d_5 Response3e=SF36_3e_5 Response3f=SF36_3f_5
Response3g=SF36_3g_5 Response3h=SF36_3h_5 Response3i=SF36_3i_5 Response3j=SF36_3j_5
Response4a=SF36_4a_5 Response4b=SF36_4b_5 Response4c=SF36_4c_5 Response4d=SF36_4d_5

Response5a=SF36_5a_5 Response5b=SF36_5b_5  Response5c= SF36_5c_5
Response6=SF36_6_5 Response7=SF36_7_5 Response8=SF36_8_5 
Response9a=SF36_9a_5  Response9b=SF36_9b_5 
Response9c=SF36_9c_5 Response9d=SF36_9d_5  Response9e=SF36_9e_5  Response9f=SF36_9f_5 
Response9g=SF36_9g_5  Response9h=SF36_9h_5  Response9i=SF36_9i_5  Response10=SF36_10_5 
Response11a=SF36_11a_5  Response11b=SF36_11b_5 Response11c=SF36_11c_5 Response11d=SF36_11d_5

;
label Response1=SF36_1_5 Response2=SF36_2_5 Response3a=SF36_3a_5 Response3b=SF36_3b_5
Response3c=SF36_3c_5 Response3d=SF36_3d_5 Response3e=SF36_3e_5 Response3f=SF36_3f_5
Response3g=SF36_3g_5 Response3h=SF36_3h_5 Response3i=SF36_3i_5 Response3j=SF36_3j_5
Response4a=SF36_4a_5 Response4b=SF36_4b_5 Response4c=SF36_4c_5 Response4d=SF36_4d_5

Response5a=SF36_5a_5 Response5b=SF36_5b_5  Response5c= SF36_5c_5
Response6=SF36_6_5 Response7=SF36_7_5 Response8=SF36_8_5 
Response9a=SF36_9a_5  Response9b=SF36_9b_5 
Response9c=SF36_9c_5 Response9d=SF36_9d_5  Response9e=SF36_9e_5  Response9f=SF36_9f_5 
Response9g=SF36_9g_5  Response9h=SF36_9h_5  Response9i=SF36_9i_5  Response10=SF36_10_5 
Response11a=SF36_11a_5  Response11b=SF36_11b_5 Response11c=SF36_11c_5 Response11d=SF36_11d_5
;
drop visitid sf36id;
run;

data sf36_d7;
set rawdata.sf36;
where visitid=80;
rename Response1=SF36_1_80 Response2=SF36_2_80 Response3a=SF36_3a_80 Response3b=SF36_3b_80
Response3c=SF36_3c_80 Response3d=SF36_3d_80 Response3e=SF36_3e_80 Response3f=SF36_3f_80
Response3g=SF36_3g_80 Response3h=SF36_3h_80 Response3i=SF36_3i_80 Response3j=SF36_3j_80
Response4a=SF36_4a_80 Response4b=SF36_4b_80 Response4c=SF36_4c_80 Response4d=SF36_4d_80

Response5a=SF36_5a_80 Response5b=SF36_5b_80 Response5c= SF36_5c_80
Response6=SF36_6_80 Response7=SF36_7_80 Response8=SF36_8_80 
Response9a=SF36_9a_80 Response9b=SF36_9b_80 
Response9c=SF36_9c_80 Response9d=SF36_9d_80  Response9e=SF36_9e_80  Response9f=SF36_9f_80 
Response9g=SF36_9g_80  Response9h=SF36_9h_80  Response9i=SF36_9i_80  Response10=SF36_10_80 
Response11a=SF36_11a_80  Response11b=SF36_11b_80 Response11c=SF36_11c_80 Response11d=SF36_11d_80;

label Response1=SF36_1_80 Response2=SF36_2_80 Response3a=SF36_3a_80 Response3b=SF36_3b_80
Response3c=SF36_3c_80 Response3d=SF36_3d_80 Response3e=SF36_3e_80 Response3f=SF36_3f_80
Response3g=SF36_3g_80 Response3h=SF36_3h_80 Response3i=SF36_3i_80 Response3j=SF36_3j_80
Response4a=SF36_4a_80 Response4b=SF36_4b_80 Response4c=SF36_4c_80 Response4d=SF36_4d_80

Response5a=SF36_5a_80 Response5b=SF36_5b_80 Response5c= SF36_5c_80
Response6=SF36_6_80 Response7=SF36_7_80 Response8=SF36_8_80 
Response9a=SF36_9a_80 Response9b=SF36_9b_80 
Response9c=SF36_9c_80 Response9d=SF36_9d_80  Response9e=SF36_9e_80  Response9f=SF36_9f_80 
Response9g=SF36_9g_80  Response9h=SF36_9h_80  Response9i=SF36_9i_80  Response10=SF36_10_80 
Response11a=SF36_11a_80  Response11b=SF36_11b_80 Response11c=SF36_11c_80 Response11d=SF36_11d_80
;
drop visitid sf36id;

run;

data sf36_d90;
set rawdata.sf36;
where visitid=110;
rename Response1=SF36_1_110 Response2=SF36_2_110 Response3a=SF36_3a_110 Response3b=SF36_3b_110
Response3c=SF36_3c_110 Response3d=SF36_3d_110 Response3e=SF36_3e_110 Response3f=SF36_3f_110
Response3g=SF36_3g_110 Response3h=SF36_3h_110 Response3i=SF36_3i_110 Response3j=SF36_3j_110
Response4a=SF36_4a_110 Response4b=SF36_4b_110 Response4c=SF36_4c_110 Response4d=SF36_4d_110

Response5a=SF36_5a_110  Response5b=SF36_5b_110  Response5c= SF36_5c_110 
Response6=SF36_6_110 Response7=SF36_7_110 Response8=SF36_8_110 
Response9a=SF36_9a_110  Response9b=SF36_9b_110 
Response9c=SF36_9c_110 Response9d=SF36_9d_110  Response9e=SF36_9e_110  Response9f=SF36_9f_110 
Response9g=SF36_9g_110  Response9h=SF36_9h_110  Response9i=SF36_9i_110  Response10=SF36_10_110 
Response11a=SF36_11a_110  Response11b=SF36_11b_110 Response11c=SF36_11c_110 Response11d=SF36_11d_110
;
label Response1=SF36_1_110 Response2=SF36_2_110 Response3a=SF36_3a_110 Response3b=SF36_3b_110
Response3c=SF36_3c_110 Response3d=SF36_3d_110 Response3e=SF36_3e_110 Response3f=SF36_3f_110
Response3g=SF36_3g_110 Response3h=SF36_3h_110 Response3i=SF36_3i_110 Response3j=SF36_3j_110
Response4a=SF36_4a_110 Response4b=SF36_4b_110 Response4c=SF36_4c_110 Response4d=SF36_4d_110

Response5a=SF36_5a_110  Response5b=SF36_5b_110  Response5c= SF36_5c_110 
Response6=SF36_6_110 Response7=SF36_7_110 Response8=SF36_8_110 
Response9a=SF36_9a_110  Response9b=SF36_9b_110 
Response9c=SF36_9c_110 Response9d=SF36_9d_110  Response9e=SF36_9e_110  Response9f=SF36_9f_110 
Response9g=SF36_9g_110  Response9h=SF36_9h_110  Response9i=SF36_9i_110  Response10=SF36_10_110 
Response11a=SF36_11a_110  Response11b=SF36_11b_110 Response11c=SF36_11c_110 Response11d=SF36_11d_110
;
drop visitid sf36id;
run;



data sf36;
merge sf36_bl sf36_d7 sf36_d90;
by participantid;


run;


/*Concomitant medications*/

data eligibilityconfirm;
set rawdata.eligibilityconfirm;

eligibilityconfirmdate=datepart(eligibilityconfirmdate );

format eligibilityconfirmdate date9.  ;
keep participantid eligibilityconfirmdate;
run;

data hot2_con;
set hot2;
keep participantid allocatedtreatment whenrandomised OperationDate eligibilityconfirmdate;
run;

data concomitantmedications;
merge rawdata.concomitantmedications eligibilityconfirm hot2_con;
by participantid;
run;

proc sort data=concomitantmedications;
by participantid concomitantmedicationsid;
run;


data concomitantmedications2;
set  concomitantmedications;
start=mdy(startdateMM,startdateDD,startdateYYYY);
end=mdy(stopdateMM,stopdateDD,stopdateYYYY);
format start date9.  end date9.;
if eligibilityconfirmdate>=start and start^=.  then keep=1;
run;

data concomitantmedications3;
set concomitantmedications2;
where keep=1;
keep participantid medicationcategory allocatedtreatment whenrandomised operationdate;
run;

data derived.concomitant_efficacy;
set  concomitantmedications3;
where whenrandomised^=. and operationdate^=.;
format MedicationCategory MASTERLISTMEDCATEGORY.;
run;

data derived.concomitant_safety;
set  concomitantmedications3 ;
where whenrandomised^=.;
format MedicationCategory MASTERLISTMEDCATEGORY.;
run;



/*!!!!!!!!!!!! BREACH CODING !!!!!!!!!!!!*/

/*Seperating the participantno info from the drug info*/
data breach;
set rawdata.ext_seriousbreach;
participantno=input(substr(seriousbreach1,1,6), 10.);
seriousbreach_pack=substr(seriousbreach1,10,4);
seriousbreach=1;
run;

proc sort data=breach;
by participantno;
run;

data hot2;
set hot2;
participant=input(participantno, 10.);
drop participantno;
run;
data hot2;
set hot2;
rename participant=participantno;
run;

proc sort data=hot2;
by participantno;
run;

data hot2;
merge hot2 breach;
by participantno;
run;

proc sort data=hot2;
by participantid;
run;

data hot2;
set hot2;
if seriousbreach^=1 and whenrandomised^=. then seriousbreach=2;
run;


/* and ((eligibilityconfirmdate-2)<end or ongoing=1) if you set this to the day of it cuts out a lot
if you code it to two days before it codes about ~890 if you leave it out it codes ~895 */


/*	Merge the coded wide datasets into HOT2 dataset	*/

data hot2;
merge hot2 biopsydetails bpardetails  
laboratoryresults posttransplantdialysis2 sf36 drugadmin;
by participantid;
run;

/*Running the SF coding through the macro to give T-scale subscale and overall scores - timepoints 5 80 and 110*/
%SF36(sf36_bl,sf36_bl_coding,5,BL);
%SF36(sf36_d7,sf36_d7_coding,80,D7);
%SF36(sf36_d90,sf36_d90_coding,110,D90);

data hot2;
merge hot2 sf36_bl_coding sf36_d7_coding sf36_d90_coding;
by participantid;
run;

/* DERIVED VARIABLES */

data HOT2;
set HOT2;
/*	Format of infusion complete for section 4.3 of SAP	*/
if infusion1complete=1 and (infusion1complete_d2=2 or infusion1complete_d2=.) then derived_infusion="Day1 only";
if infusion1complete_d2=1 and (infusion1complete=2 or infusion1complete=.) then derived_infusion="Day2 only";
if infusion1complete=1 and infusion1complete_d2=1 then derived_infusion="Both";
if (infusion1complete_d2=2 or infusion1complete_d2=.) and (infusion1complete=2 or infusion1complete=.) 
then derived_infusion="Neither";

/*AGE*/
derived_RecipientAge= INT((datepart(whenrandomised)-datepart(dateofbirth))/365.25);
if derived_RecipientAge<=50 & derived_RecipientAge^=. then derived_RecipientAge_bin=0;
if derived_RecipientAge>50 & derived_RecipientAge^=. then derived_RecipientAge_bin=1;

if derived_RecipientAge<65 & derived_RecipientAge^=. then derived_RecipientAge_cat=0;
if derived_RecipientAge>=65 & derived_RecipientAge<85 & derived_RecipientAge^=. then derived_RecipientAge_cat=1;
if derived_RecipientAge>=85  & derived_RecipientAge^=. then derived_RecipientAge_cat=2;


derived_DonorAge= INT((datepart(whenrandomised)-datepart(donordob))/365.25);
if derived_DonorAge=. then derived_DonorAge=donorage;
if derived_donorAge<=50 & derived_donorAge^=. then derived_donorAge_bin=0;
if derived_donorAge>50 & derived_donorAge^=. then derived_donorAge_bin=1;

if derived_donorAge<65 & derived_donorAge^=. then derived_donorAge_cat=0;
if derived_donorAge>=65 & derived_donorAge<85 & derived_donorAge^=. then derived_donorAge_cat=1;
if derived_donorAge>=85  & derived_donorAge^=. then derived_donorAge_cat=2;

derived_timesincedialysis=INT((datepart(whenrandomised)-datepart(dialysisdate)));

derived_years_transpt=intck("year", datepart(PreviousTransplantDate),datepart(whenrandomised));

/* HLA matching 
[categorical, defined in 4 levels: 
Level 1- 000; 
Level 2 - 200, 210, 100, 110, 201, 101, 001, 010; 
Level 3 - 220, 120, 211, 111, 020, 011; 
Level 4 - 221, 121, 202, 021, 002, 102, 012, 112, 212, 022, 122, 222]*/

derived_HLA=cat(hlamatching1,hlamatching2,hlamatching3);

if derived_HLA="000" then derived_HLA_cat=1;
if derived_HLA="200" or derived_HLA="210" or derived_HLA= "100"  or derived_HLA="110" 
or derived_HLA= "201" or derived_HLA= "101" or derived_HLA= "001" 
or derived_HLA= "010" then  derived_HLA_cat=2;
if  derived_HLA="220"  or derived_HLA="120"  or derived_HLA="211"  or derived_HLA="111"  
or derived_HLA="020"  or derived_HLA="011" then derived_HLA_cat=3;

if derived_HLA="221" or derived_HLA="121" or derived_HLA= "202" or derived_HLA=  "021" or derived_HLA= "002"
 or derived_HLA=  "102" or derived_HLA=  "012" or derived_HLA=  "112" or derived_HLA=  "212" or derived_HLA=  "022" 
or derived_HLA=  "122" or derived_HLA=  "222" then  derived_HLA_cat=4;



/*Surgical */
derived_ColdIschaemiaTime=hms(ColdIschaemiaTimeHH, ColdIschaemiaTimeMM,0);
derived_WarmIschaemiaTime=hms(0, WarmIschaemiaTime,0);
derived_WarmIschTime2=hms(0,SecondWarmIschaemiaTime,0);
derived_surgeryDuration=hms(SurgeryDurationHH,SurgeryDurationMM,0);


/*	Primary outcome			*/
if dialysis_day_1=3 and dialysis_day_2=3 and dialysis_day_3=3 then
creatinine_0_3=(Creatinine_Day_0-creatinine_day_3)/creatinine_day_0;
if  dialysis_day_2=3 and dialysis_day_3=3 and dialysis_day_4=3 then
creatinine_1_4=(creatinine_day_1-creatinine_day_4)/creatinine_day_1;
if  dialysis_day_3=3 and dialysis_day_4=3 and dialysis_day_5=3 then
creatinine_2_5=(creatinine_day_2-creatinine_day_5)/creatinine_day_2;
if  dialysis_day_4=3 and dialysis_day_5=3 and dialysis_day_6=3 then
creatinine_3_6=(creatinine_day_3-creatinine_day_6)/creatinine_day_3;
if  dialysis_day_5=3 and dialysis_day_6=3 and dialysis_day_7=3 then
creatinine_4_7=(creatinine_day_4-creatinine_day_7)/creatinine_day_4;
/*	Coding days to functioning graft 	*/
if creatinine_0_3>.271 and creatinine_0_3^=. then derived_function=3;
if creatinine_1_4>.271 and creatinine_1_4^=. and derived_function=. then derived_function=4;
if creatinine_2_5>.271 and creatinine_2_5^=. and derived_function=. then derived_function=5;
if creatinine_3_6>.271 and creatinine_3_6^=. and derived_function=. then derived_function=6;
if creatinine_4_7>.271 and creatinine_4_7^=. and derived_function=. then derived_function=7;

/*	Coding missing for derived_funtion and immediate function coding		*/
/*
if derived_function=. then derived_function=99;

if (Creatinine_Day_0=. and Creatinine_Day_1=. and Creatinine_Day_2=.
and Creatinine_Day_3=. and Creatinine_Day_4=. and Creatinine_Day_5=. 
and Creatinine_Day_6=. and Creatinine_Day_7=.) then derived_function=.;
*/
if derived_function=3 then derived_immediateFunct=1;

else if ^(Creatinine_Day_0=. and Creatinine_Day_1=. and Creatinine_Day_2=. 
and Creatinine_Day_3=. and Creatinine_Day_4=. and Creatinine_Day_5=. 
and Creatinine_Day_6=. and Creatinine_Day_7=.)  then derived_immediateFunct=2;

if derived_function=. then derived_immediateFunct=.;

/*	Coding delayed graft function	*/
if derived_function^=. then Derived_DGF=2;
if ^(Creatinine_Day_0=. and Creatinine_Day_1=. and Creatinine_Day_2=. and 
Creatinine_Day_3=. and Creatinine_Day_4=. and Creatinine_Day_5=. and 
Creatinine_Day_6=. and Creatinine_Day_7=.) and Derived_DGF=. then derived_DGF=1;

if (Creatinine_Day_0=. and Creatinine_Day_1=. and Creatinine_Day_2=. and 
Creatinine_Day_3=. and Creatinine_Day_4=. and Creatinine_Day_5=. and 
Creatinine_Day_6=. and Creatinine_Day_7=.) then Derived_DGF=.;

assess=2;
creatinine_0_7=(creatinine_day_0-creatinine_day_7)/creatinine_day_0;
if creatinine_0_7<=0.271 and Derived_DGF=2 and  
dialysis_day_1=3 and dialysis_day_2=3 and dialysis_day_3=3 and dialysis_day_4=3 and dialysis_day_5=3 and dialysis_day_6=3 and dialysis_day_7=3 
then assess=1;

/* Coding DGF for descriptive table		*/
derived_dgf_cat=derived_dgf;
if creatinine_0_7<0 and derived_dgf=1 then derived_dgf_cat=0;


format derived_DGF masterlistyn. assess masterlistyn.;

/*Coding secondary outcome dialysis in first week post transplant*/

if dialysis_day_1<=2 or dialysis_day_2<=2 or dialysis_day_3<=2 or
dialysis_day_4<=2 or dialysis_day_5<=2 or dialysis_day_6<=2 or dialysis_day_7<=2
then derived_dial_wk1=1;

if  (dialysis_day_1=3 and dialysis_day_2=3 and 
dialysis_day_3=3 and dialysis_day_4=3 and 
dialysis_day_5=3 and dialysis_day_6=3 and 
dialysis_day_7=3) or (

dialysis_day_1=3 and dialysis_day_2=3 and 
dialysis_day_3=3 and dialysis_day_4=3 and 
dialysis_day_5=3 and dialysis_day_6=3 and
dialysis_day_7=. and derived_dgf=2) then derived_dial_wk1=2;




/*Biopsy BPAR*/

if biopsyvisit_20=2 then biopsyvisit_20=0;
if biopsyvisit_30=2 then biopsyvisit_30=0;
if biopsyvisit_40=2 then biopsyvisit_40=0;
if biopsyvisit_50=2 then biopsyvisit_50=0;
if biopsyvisit_60=2 then biopsyvisit_60=0;
if biopsyvisit_70=2 then biopsyvisit_70=0;
if biopsyvisit_80=2 then biopsyvisit_80=0;
if biopsyvisit_100=2 then biopsyvisit_100=0;


derived_nobiopsy=biopsyvisit_20+biopsyvisit_30+biopsyvisit_40+biopsyvisit_50+ 
biopsyvisit_60+biopsyvisit_70+biopsyvisit_80+biopsyvisit_100; 

if (biopsyvisit_20=0 and  biopsyvisit_30=0 and  biopsyvisit_40=0 and  biopsyvisit_50=0 and  
biopsyvisit_60=0 and  biopsyvisit_70=0 and  (biopsyvisit_80=0 or biopsyvisit_80=.) and biopsyvisit_100=0) 
then derived_nobiopsy=0;




if bparvisit_20>1 or bparvisit_30>1 or bparvisit_40>1 or bparvisit_50>1 or
bparvisit_60>1 or bparvisit_70>1 or bparvisit_80>1 or bparvisit_100>1 then derived_bpar=1; 
else if  derived_nobiopsy^=. then derived_bpar=2;
log_creatinine_day_30=log(creatinine_day_30);
log_creatinine_day_90=log(creatinine_day_90);

if DischargeDate^=. and WhenRandomised^=. then 
derived_lengthofstay= intck('day',  datepart(eligibilityconfirmdate),datepart(DischargeDate), 'continuous');
derived_log_lengthofstay=log(derived_lengthofstay);

/*SF36*/
derived_change_PCS_bld7=PCS_d7-PCS_bl;
derived_change_PCS_bld90=PCS_d90-PCS_bl;

derived_change_MCS_bld7=MCS_d7-MCS_bl;
derived_change_MCS_bld90=MCS_d90-MCS_bl;



run;




data derived.hot2_efficacy;
set hot2;
where whenrandomised^=. and operationdate^=. ;
run;


proc print data=derived.hot2_efficacy;
var Participantid participantno whenrandomised operationdate date_of_change date_of_death other_reason;
run;


data derived.hot2_safety;
set hot2;
where whenrandomised^=.;
run;


proc print data=derived.hot2_safety ;
var Participantid participantno whenrandomised operationdate date_of_change date_of_death other_reason;
run;




/* Code for blind primary outcomes for lorna check */
/*

proc print data= derived.hot2_efficacy;
var 

dialysis_day_1-dialysis_day_7 Creatinine_Day_0-Creatinine_Day_7 
creatinine_0_3--creatinine_4_7
Derived_DGF derived_immediateFunct derived_function derived_dial_wk1
derived_dgf_cat
;

format derived_dgf_cat dgf_cat.   Derived_DGF derived_bpar masterlistyn. derived_immediateFunct derived_bpar masterlistyn. derived_dial_wk1 derived_bpar masterlistyn.;

run;


proc print data=hot2;
var participantid ageatrandomisation derived_DonorAge whenrandomised donordob donorage;
run;


data Blinded_lorna_primary_hot2;
set  derived.hot2_efficacy;
keep
dialysis_day_1-dialysis_day_7 Creatinine_Day_0-Creatinine_Day_7 
creatinine_0_3--creatinine_4_7
Derived_DGF derived_immediateFunct derived_function derived_dial_wk1
derived_dgf_cat
;

format derived_dgf_cat dgf_cat.   Derived_DGF derived_bpar masterlistyn. derived_immediateFunct derived_bpar masterlistyn. derived_dial_wk1 derived_bpar masterlistyn.;

run;


