
*******************************************************
* Edinburgh University - ECTU
*
* HOT2 Final Report 'Formats.sas' 
* Hannah Ensor 
* Formats for HOT2 Final analysis
*******************************************************;

libname formats "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\04_Formats";


proc format library=formats ;

value hla_cat 1="Level 1" 2="Level 2" 3="Level 3" 4="Level 4" .="Missing";
value age_bin 0="<=50" 1=">50";
value age_cat 0="<65" 1="65 - 84" 2=">=85";
value function 3="Day 3" 4="Day 4" 5="Day 5" 6="Day 6" 7="Day 7" .="DGF";
value dgf_cat 0="Increased Creatinine" 1=" Decrease<10% per day #nfor 3 consecutive days" 2="No DGF";
value immediate_funt 1="Yes" 2="No" .="DGF";
value site 11="Edinburgh" 13="Cardiff" ;
value timepfmt 5="Baseline" 80="Day 7" 110="Day 90";
value mini_age 1=">50" 2="<=50" ;
value mini_NRP 1="Yes" 2="No"  0="N/A";
value DBDDCDNRPrand 1="DBD" 2="DCD & NRP=Yes" 3="DCD & NRP=No";
run;

%let names2= MasterListCytomStatus masterlistsae

MasterListAECausality MasterListAEOutcome MasterListAESeverity
MasterListAllToNoneTime MasterListBetterWorse MasterListBloodsDialysis MasterListBPAR
 
MasterListChangeStatusWithdrawalWho MasterListCHINHS MasterListCytomStatus MasterListDataset
MasterListDefTrueFalse MasterListDiabetesType MasterListDialysisDetails MasterListDialysisMode
MasterListDonorDeath MasterListDonorType MasterListDrugPacks MasterListEmployment
MasterListEthnicity MasterListExcellentToPoor MasterListExpected MasterListFluorIntensity
MasterListGender MasterListHourValues MasterListInductionTherapy AuditActionMasterList Treatments
MasterListInfusionStopped  MasterListKidneyFailure MasterListLimited MasterListMedCategory
MasterListMedDRACode MasterListMedFrequency MasterListMedRoute MasterListMedUnits
MasterListMinuteValues MasterListNHSBoard MasterListNoneExtremely MasterListNoneLittleBit 
MasterListNoneVerySevere MasterListNoProceedReason MasterListPageName MasterListParticipantStatus
MasterListPosNeg MasterListPregTest MasterListRenalCauseOfFailure MasterListRenalTransplantHistory
MasterListSAE MasterListSex MasterListSmokingStatus MasterListSymbol MasterListSymbolLess
MasterListTimepoints MasterListTreatmentName MasterListVisit MasterListYesNo MasterListYN
MasterListZeroToTwo

;


proc sql;
		connect to odbc(dsn=HOT2 uid=hensor);
		create table MLChangeStatusWithdrawalReason as
		select * from connection to odbc (select * from MasterListChangeStatusWithdrawalReason);
		disconnect from odbc;
		quit;
	run;







%put &names2;

%MACRO formats;
%let i=1;
	%do %until(NOT %length(%scan(&NAMES2,&I)));


proc sql;
		connect to odbc(dsn=HOT2 uid=hensor);
		create table %scan(&NAMES2,&i) as
		select * from connection to odbc (select * from %scan(&NAMES2,&i));
		disconnect from odbc;
		quit;
	run;

proc contents data = %scan(&NAMES2,&i)
out = vars(keep = varnum name)
noprint;
run; 
proc sort data=vars;
by VARNUM;
run;
proc sql noprint nowarn;
 select distinct name
 into :start separated by ', '
 from vars
 where varnum in (1)
 order by varnum;
quit; 
proc sql noprint nowarn;
 select distinct name
 into :label separated by ', '
 from vars
 where varnum in (2)
 order by varnum;
quit; 
%put &start; 
%put &label;

%local ref;
%let ref=%scan(&NAMES2,&i);

data %scan(&NAMES2,&i);
set %scan(&NAMES2,&i) end = last;
retain FMTNAME "&ref"; *** format name;
length LABEL $200;
START= &start; *** left side value;
LABEL= &label; *** right side value, should be character;
output;
run;
*** output as a format;
proc format library=formats cntlin = &ref;
run; 
%let i=&i+1;
	%end;
%MEND;
%formats;


%let names1=
MLChangeStatusWithdrawalStatus

;
%let names2=
MasterListChangeStatusWithdrawalStatus

;


%MACRO formatsshort;
%let i=1;
	%do %until(NOT %length(%scan(&NAMES2,&I)));


proc sql;
		connect to odbc(dsn=HOT2 uid=hensor);
		create table %scan(&NAMES1,&i) as
		select * from connection to odbc (select * from %scan(&NAMES2,&i));
		disconnect from odbc;
		quit;
	run;

proc contents data = %scan(&NAMES1,&i)
out = vars(keep = varnum name)
noprint;
run; 
proc sort data=vars;
by VARNUM;
run;
proc sql noprint nowarn;
 select distinct name
 into :start separated by ', '
 from vars
 where varnum in (1)
 order by varnum;
quit; 
proc sql noprint nowarn;
 select distinct name
 into :label separated by ', '
 from vars
 where varnum in (2)
 order by varnum;
quit; 
%put &start; 
%put &label;

%local ref;
%let ref=%scan(&NAMES1,&i);

data %scan(&NAMES1,&i);
set %scan(&NAMES1,&i) end = last;
retain FMTNAME "&ref"; *** format name;
length LABEL $200;
START= &start; *** left side value;
LABEL= &label; *** right side value, should be character;
output;
run;
*** output as a format;
proc format library=formats cntlin = &ref;
run; 
%let i=&i+1;
	%end;
%MEND;
%formatsshort;
