*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report 'AE and Pregnancy code.sas'			*
* Hannah Ensor 											*
* This programme codes the descriptive tables:			*
*********************************************************;




data pregnancy;
set &safety.;
where ChhildbearingPotential=1;
test=put(datepart(pregnancytestdate ),date9.);
run;




data adverse;
set rawdata.adverseevents;
startd=put(datepart(startdate),date9.);
assessd=put(datepart(dateofassessment),date9.); 
resolvedd=put(datepart(dateresolved),date9.);
run;

data rand;
set derived.hot2_safety;
daterand=put(datepart(whenrandomised),date9.);
keep participantid daterand &treat. seriousbreach;
format &treat.  masterlisttreatmentname.;
run;

data adverse;
merge adverse rand;
by participantid;
run;

data adverse;
set adverse;
where meddracode^=.;
run;

proc sort data=adverse;
by meddracode;
run;

/*Summary tables for SAE*/

proc sql;
   create table new as 
     select count(distinct(participantid)) as participantscount,
	        count(participantid) as noevents
			
             from rawdata.adverseevents;
quit;

proc transpose data=new out=output1;
run;

data output1;
set output1;
rename col1=N1;
if _name_="participantscount" then order=1;
if _name_="noevents" then order=2;
run;

proc tabulate data=rawdata.adverseevents out=output2;
class severity causality expectedness outcome meddracode;
table severity;
table causality;
table expectedness;
table outcome;
table meddracode;
format severity masterlistaeseverity. causality masterlistaecausality. 
expectedness masterlistexpected. outcome masterlistaeoutcome. meddracode masterlistmeddracode.; 
run;


data output2;
length descrip2 $200  ;
set output2;
if severity^="" then do; order=3; descrip2=put(severity, masterlistaeseverity. ); end;
if causality^="" then do; order=4; descrip2=put(causality,masterlistaecausality. );end;
if expectedness^="" then do; order=5; descrip2=put(expectedness,masterlistexpected. );end;
if outcome^="" then do; order=6; descrip2=put(outcome,masterlistaeoutcome.);end;
if meddracode^="" then do; order=7; descrip2=put(meddracode,masterlistmeddracode.);end;
rename N=N1;
run;

data results.AE_tables;
set output1 output2;
run;
