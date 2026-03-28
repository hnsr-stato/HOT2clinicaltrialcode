*************************************************************************
* Edinburgh University - ECTU											*	
*																		*
* HOT2 Final Report 'report.sas' 										*
* Hannah Ensor 27/04/2021 												*
* This programme outputs the final report 								*
* changes:																*
*	The report outputs are edited so that they will not run and 		*
*	accidentally save over important trials reports. Please speak		*
*	to the appropriate ECTU staff memeber who can help you change this.	*
*																		*
*	11.10.2021 Changes to report text as a results of the validation
*************************************************************************;

libname rawdata "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\02_Rawdata";
libname derived "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\03_Derived";
libname results "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\05_Results";

libname formats "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\04_Formats";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Macros\Macros for table construction.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Macros\SF-36 macro.sas";


%let treat=allocatedtreatment;

/*	Points program to the location of formats		*/
options  fmtsearch=(formats);

%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Data sort.sas";

/*	Points program to the location of formats		*/
options  fmtsearch=(formats);

data efficacy;
set derived.hot2_efficacy;
format 

derived_DonorAge_bin age_bin. derived_DonorAge_cat age_cat. donorgender masterlistsex.
derived_RecipientAge_bin age_bin. derived_RecipientAge_cat age_cat. KidneyFailureCause MasterListKidneyFailure. 
donorEthnicity MasterListEthnicity. Ethnicity MasterListEthnicity. gender masterlistsex. 
diabetes MasterListDiabetesType. PeripheralVascularDisease masterlistyn. CerebrovascularAccidentStroke masterlistyn. 
IschaemicHeartDisease masterlistyn. Hypertension masterlistyn. UrinaryTractInfection masterlistyn.
UrinaryOutflowProblems masterlistyn. CMVProphPrescribed masterlistyn. RecipientCMVStatus MasterListCytomStatus. 
smokingstatus MasterListSmokingStatus. dialysismode masterlistdialysismode. history MasterListRenalTransplantHistory. 
causeoffailure MasterListRenalCauseOfFailure. derived_hla_cat hla_cat. Antibodies masterlistyn.  
FluoresceinIntensity MasterListFluorIntensity. DonorCauseOfDeath MasterListDonorDeath. DonorType MasterListDonorType.
NRP masterlistyn. DonorHypertension masterlistyn.
HypothermicMachinePerfusion  masterlistyn. DualKidneyTransplant masterlistyn. Transfusion masterlistyn. 
Derived_dgf masterlistyn. derived_function function.

&treat. masterlisttreatmentname.
derived_dgf_cat dgf_cat. derived_breach masterlistyn. derived_dial_wk1 masterlistyn. 
derived_immediateFunct immediate_funt.   derived_bpar masterlistyn.

AgeBandAtRandomisation  mini_age.  NRPAtRandomisation mini_NRP.
DBDDCDAtRandomisation MasterListDonorType. 
DBDDCDNRPBandAtRandomisation DBDDCDNRPrand.;
run;

data safety;
set derived.hot2_safety;
format 
derived_DonorAge_bin age_bin. derived_DonorAge_cat age_cat. donorgender masterlistsex.
derived_RecipientAge_bin age_bin. derived_RecipientAge_cat age_cat. KidneyFailureCause MasterListKidneyFailure. 
donorEthnicity MasterListEthnicity. Ethnicity MasterListEthnicity. gender masterlistsex. 
diabetes MasterListDiabetesType. PeripheralVascularDisease masterlistyn. CerebrovascularAccidentStroke masterlistyn. 
IschaemicHeartDisease masterlistyn. Hypertension masterlistyn. UrinaryTractInfection masterlistyn.
UrinaryOutflowProblems masterlistyn. CMVProphPrescribed masterlistyn. RecipientCMVStatus MasterListCytomStatus. 
smokingstatus MasterListSmokingStatus. dialysismode masterlistdialysismode. history MasterListRenalTransplantHistory. 
causeoffailure MasterListRenalCauseOfFailure. derived_hla_cat hla_cat. Antibodies masterlistyn.  
FluoresceinIntensity MasterListFluorIntensity. DonorCauseOfDeath MasterListDonorDeath. DonorType MasterListDonorType.
NRP masterlistyn. DonorHypertension masterlistyn. 
AgeBandAtRandomisation  mini_age.  NRPAtRandomisation mini_NRP.
DBDDCDAtRandomisation MasterListDonorType. 
DBDDCDNRPBandAtRandomisation DBDDCDNRPrand.
;

run;


/*********************************************************************************/
/*				.) Count in various groups				   						 */
/*********************************************************************************/
%let efficacy=efficacy;
%let safety=safety;
%let fname = %sysfunc(today(),date9.);
%let word = -;

%let report=HOT2 Final Report v1.0;
/*Count in each group - efficacy dataset*/

proc freq data=&efficacy.;
where OperationDate^=.;
	tables &treat. /out=numberingroups;
run;

data temp1;
  set numberingroups(where=(&treat.=1));
  call symputx("treatdonotstart_eff",COUNT);
run;
data temp2;
  set numberingroups(where=(&treat.=2));
  call symputx("treatstart_eff",COUNT);
run;
data temp;
	 merge temp1(rename=(COUNT=count1)) temp2(rename=(COUNT=count2));
	 Main=sum(of count1 count2);
  	call symputx("treatmain_eff",main);
run;
%put treatmain_eff=&treatmain_eff.;
%put treatdonotstart_eff=&treatdonotstart_eff.;
%put treatstart_eff=&treatstart_eff.;



/*Count in each group - safety dataset*/
proc freq data=&safety.;
	tables &treat. /out=numberingroups;
run;

data temp1;
  set numberingroups(where=(&treat.=1));
  call symputx("treatdonotstart_safety",COUNT);
run;
data temp2;
  set numberingroups(where=(&treat.=2));
  call symputx("treatstart_safety",COUNT);
run;
data temp;
	 merge temp1(rename=(COUNT=count1)) temp2(rename=(COUNT=count2));
	 Main=sum(of count1 count2);
  	call symputx("treatmain_safety",main);
run;
%put treatmain_safety=&treatmain_safety.;
%put treatdonotstart_safety=&treatdonotstart_safety.;
%put treatstart_safety=&treatstart_safety.;



OPTIONS MISSING=" " ;
ODS ESCAPECHAR='#';
/*	This code will not run in case it overides important final report documentation		*/
*ods rtf file='Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\06_Report\RTF folder\HOT2 FINAL REPORT V1.0 RTF file.rtf';


%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\CONSORT\consort code.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Descriptive stats\2. Baseline.sas";

%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Descriptive stats\3. Deviations and adherence.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Descriptive stats\4. Surgical procedure.sas";

%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Primary analysis\5. Primary analysis.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Secondary analysis\6.1 Secondary outcome.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Safety\AE and pregnancy code.sas";



ods trace on;
option symbolgen;



options nodate pageno=1;
options orientation=landscape;
OPTIONS CENTRE;
goptions device=actximg;

/*	This code will not run in case it overides important final report documentation		*/
*ods pdf file= "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\06_Report\HOT2 FINAL REPORT V1.0.pdf" startpage=no style=journal  nogtitle ; 
/*

*/
title1 font=arial height=16pt "CONFIDENTIAL";
title2 font=arial height=16pt "HOT2 Final Report analysed at &sysdate9. by Hannah M. Ensor";
title3 font=arial height=16pt "HOT2 Final Report data downloaded 31AUG2021";
title5 height=12pt "Version 1.0";
title6 " ";
footnote1 height=10pt "All analyses in this report were performed with SAS 9.4.";
footnote2 height=10pt "Safety and Efficacy population created and documented at: 
:/ECTU Current Trials/1 CURRENT PROJECTSHOT2/TMF/9. CRF_STATS_DM/9.2 STATS/Analysis Population Agreement";
footnote3 height=10pt "Final report programs located at: 
:/ECTU Current Trials/1 CURRENT PROJECTS/HOT2/TMF/9. CRF_STATS_DM/9.2 STATS/Unblinded/Final Report/HME/01_Code";
ods pdf text='#S={just=c preimage="W:\Admin\Graphics\HOT2-logo-FINAL-COLOUR-small.jpg"}';



*ods pdf text='00'x;

title;
footnote;
footnote10 font=arial height=10pt "CONFIDENTIAL #n HOT2 Final Report, run on &sysdate9.";


/*		Tables for analysis		*/
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\CONSORT\Descriptive tables.sas";

%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Primary analysis\Tables primary.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Secondary analysis\Tables secondary.sas";
%include "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\01_Code\Safety\AE and pregnancy tables.sas";



ods trace off;
ods pdf close; 
run;
ods rtf close;
