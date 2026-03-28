*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report '5. Primary outcome.sas'				*
* Hannah Ensor 26/04/2021 								*
* This programme analyses the primary outcome			*
* changes:												*
*********************************************************;

%let dataset=efficacy;



%cat(&efficacy.,Derived_dgf,&treat.,Derived_dgf,Derived_dgf ,1);
%cat(&efficacy.,Derived_dgf_cat,&treat.,Derived_dgf_cat,Derived_dgf_cat ,2);


data results.decrip_primary;
set Derived_dgf Derived_dgf_cat;
	if  &dataset._active=" " & descrip2 ne "Missing"  then &dataset._active="0 (0%)";
	if &dataset._placebo=" " & descrip2 ne "Missing" then &dataset._placebo="0 (0%)";
	if &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";
run;

proc tabulate data= &efficacy. missing;
class assess;
table  assess all;
run;


proc logistic data=&efficacy. descending simple ;
class  derived_dgf &treat. ;
model derived_dgf =&treat. / ;
ods output  oddsratios =p1 parameterestimates=p2 ClassFreq=p3;
run;





data p2_2;
set p2;
where ClassVal0="Active";
keep WaldChiSq ProbChiSq;
run;

data results.primary_table;
merge p1 p2_2;
if effect="AllocatedTreatment Active vs Placebo" then effect="Active vs Placebo";
run;



/*
data p3_2;
set p3;
keep value total;
run;
proc transpose data=p3_2 out=p3_3;
id value;
run;
*/




/*Subgroup analyses*/

data recpage1;
set &efficacy.;
where derived_RecipientAge_bin=0;
run;
%cat(recpage1,derived_dgf,&treat.,derived_dgf,derived_dgf,1);

data recpage_1;
set derived_dgf;
rename recpage1_active =efficacy_active recpage1_placebo=efficacy_placebo recpage1_all= efficacy_all;
x=0;
format x age_bin.;
run;
data recpage2;
set &efficacy.;
where derived_RecipientAge_bin=1;
run;
%cat(recpage2,derived_dgf,&treat.,derived_dgf,derived_dgf,2);

data recpage_2;
set derived_dgf;
rename recpage2_active =efficacy_active recpage2_placebo=efficacy_placebo recpage2_all= efficacy_all;
x=1;
format x age_bin.;
run;


data results.primary_sub_agerec;
set  recpage_1 recpage_2
;
	if  &dataset._active=" " & descrip2 ne "Missing"  then &dataset._active="0 (0%)";
	if &dataset._placebo=" " & descrip2 ne "Missing" then &dataset._placebo="0 (0%)";
	if &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";
count=11;
run;



data donage1;
set &efficacy.;
where derived_DonorAge_bin=0;
run;
%cat(donage1,derived_dgf,&treat.,derived_dgf,derived_dgf,5);

data donage_1;
set derived_dgf;
rename donage1_active =efficacy_active donage1_placebo=efficacy_placebo donage1_all= efficacy_all;
x=0;
format x age_bin.;
run;
data donage2;
set &efficacy.;
where derived_DonorAge_bin=1;
run;
%cat(donage2,derived_dgf,&treat.,derived_dgf,derived_dgf,6);

data donage_2;
set derived_dgf;
rename donage2_active =efficacy_active donage2_placebo=efficacy_placebo donage2_all= efficacy_all;
x=1;
format x age_bin.;
run;


data results.primary_sub_agedon;
set  donage_1 donage_2
;
	if  &dataset._active=" " & descrip2 ne "Missing"  then &dataset._active="0 (0%)";
	if &dataset._placebo=" " & descrip2 ne "Missing" then &dataset._placebo="0 (0%)";
	if &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";
count=11;
run;


data dontype1;
set &efficacy.;
where donortype=1;
run;
%cat(dontype1,derived_dgf,&treat.,derived_dgf,derived_dgf,5);

data dontype_1;
set derived_dgf;
rename dontype1_active =efficacy_active dontype1_placebo=efficacy_placebo dontype1_all= efficacy_all;
x=1;
format x  MasterListDonorType.;
run;
data dontype2;
set &efficacy.;
where donorType=2;
run;
%cat(dontype2,derived_dgf,&treat.,derived_dgf,derived_dgf,6);

data dontype_2;
set derived_dgf;
rename dontype2_active =efficacy_active dontype2_placebo=efficacy_placebo dontype2_all= efficacy_all;
x=2;
format x  MasterListDonorType.;
run;


data results.primary_sub_dontype;
set  dontype_1 dontype_2
;
	if  &dataset._active=" " & descrip2 ne "Missing"  then &dataset._active="0 (0%)";
	if &dataset._placebo=" " & descrip2 ne "Missing" then &dataset._placebo="0 (0%)";
	if &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";
count=11;
run;






data breachy;
set &efficacy.;
where seriousbreach=1;
run;
%cat(breachy,derived_dgf,&treat.,derived_dgf,derived_dgf,5);

data breach_y;
set derived_dgf;
rename breachy_active =efficacy_active breachy_placebo=efficacy_placebo breachy_all= efficacy_all;
x=1;
format x masterlistyn.;
run;
data breachn;
set &efficacy.;
where seriousbreach=2;
run;
%cat(breachn,derived_dgf,&treat.,derived_dgf,derived_dgf,6);

data breach_n;
set derived_dgf;
rename breachn_active =efficacy_active breachn_placebo=efficacy_placebo breachn_all= efficacy_all;
x=2;
format x masterlistyn.;
run;


data results.primary_sub_breach;
set  breach_y breach_n
;
	if  &dataset._active=" " & descrip2 ne "Missing"  then &dataset._active="0 (0%)";
	if &dataset._placebo=" " & descrip2 ne "Missing" then &dataset._placebo="0 (0%)";
	if &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";
count=11;
run;
