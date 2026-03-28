*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report '2. Baseline.sas' 					*
* Hannah Ensor 27/04/2021 								*
* This programme sorts the data for baseline table *
* changes:												*
*********************************************************;


%MACRO baseline(dataset,concomitant,M1,M2);

%let name=derived_RecipientAge;
%let header=Recipient Age;
%let order=1;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

%let name=height;
%let header=Height;
%let order=6;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

	%let name=Weight;
%let header=Weight;
%let order=7;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

	%let name=derived_timesincedialysis;
%let header=derived_timesincedialysis (days);
%let order=22;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

		%let name=dialysisduration;
%let header=dialysisduration (months);
%let order=23;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

	%let name=derived_years_transpt;
%let header=derived_years_transpt;
%let order=25;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);



/*Similarly for each categorical variable*/

%cat(&dataset.,derived_RecipientAge_bin,&treat.,derived_RecipientAge_bin, derived_RecipientAge_bin,2);
%cat(&dataset.,derived_RecipientAge_cat,&treat.,derived_RecipientAge_cat, derived_RecipientAge_cat,3);
%cat(&dataset.,gender,&treat.,gender,gender,4);
%cat(&dataset.,ethnicity,&treat.,ethnicity, ethnicity,5);
%cat(&dataset.,KidneyFailureCause,&treat.,KidneyFailureCause,KidneyFailureCause,8);
%cat(&dataset.,diabetes,&treat.,diabetes,diabetes,9);
%cat(&dataset.,PeripheralVascularDisease,&treat.,PeripheralVascularDisease,PeripheralVascularDisease,10);
%cat(&dataset.,CerebrovascularAccidentStroke,&treat.,CerebrovascularAccidentStroke,CerebrovascularAccidentStroke,11);

%cat(&dataset.,IschaemicHeartDisease,&treat.,IschaemicHeartDisease,IschaemicHeartDisease,12);
%cat(&dataset.,Hypertension,&treat.,Hypertension,Hypertension,13);
%cat(&dataset.,UrinaryTractInfection,&treat.,UrinaryTractInfection,UrinaryTractInfection,14);
%cat(&dataset.,UrinaryOutflowProblems,&treat.,UrinaryOutflowProblems,UrinaryOutflowProblems,15);
/*%cat(&dataset.,RecipientCMVStatus,&treat.,RecipientCMVStatus,RecipientCMVStatus,16);
%cat(&dataset.,CMVProphPrescribed,&treat.,CMVProphPrescribed,CMVProphPrescribed,17);*/
%cat(&dataset.,smokingstatus,&treat.,smokingstatus,smokingstatus,18);



/* 		Concomitant medication		*/

%catconsort(&concomitant.,MedicationCategory,&treat.,MedicationCategory,MedicationCategory,19);

proc sort data = &concomitant. NODUPKEY;
by participantid medicationcategory;
run;

data concomitant_nodup;
set &concomitant.;
rename MedicationCategory =MedicationCategory_nodup;run;

%catconsort(concomitant_nodup,MedicationCategory_nodup,&treat.,MedicationCategory_nodup,MedicationCategory_nodup,20);



data MedicationCategory;
set MedicationCategory;
rename efficacy_1=efficacy_&M1. efficacy_2=efficacy_&M2.;
run;
data MedicationCategory_nodup;
set MedicationCategory_nodup;
rename efficacy_1=efficacy_&M1. efficacy_2=efficacy_&M2.;
run;



/*						*/

%cat(&dataset.,dialysismode,&treat.,dialysismode,dialysismode,21);
%cat(&dataset.,history,&treat.,history,history,24);
%cat(&dataset.,causeoffailure,&treat.,causeoffailure,causeoffailure,26);
%cat(&dataset.,derived_hla_cat,&treat.,derived_hla_cat,derived_hla_cat,27);
%cat(&dataset.,Antibodies,&treat.,Antibodies,Antibodies,28);
%cat(&dataset.,FluoresceinIntensity,&treat.,FluoresceinIntensity,FluoresceinIntensity,29);


proc tabulate data=&dataset. out=CMV;
class DonorCytomegalovirus RecipientCMVStatus &treat.;
table DonorCytomegalovirus*RecipientCMVStatus, (&treat. all )*(N colpctn);
run;


data cmv;
set cmv;
	pctn_001=pctn_001/100;
	per=put(pctn_001, percent10.0); /*I have used percentages here without decimal places but could use percent10.1 for example*/

	n2=cats("(",per,")");
	&dataset.=catx( " ", n, n2);

	pctn_000=pctn_000/100;
	perall=put(pctn_000, percent10.0); /*I have used percentages here without decimal places but could use percent10.1 for example*/
	nall=cats("(",perall,")");	
	if n2="()" then &dataset.=catx( " ", n, nall);
	run;






data cmv1;
set cmv;
where &treat.=1;
rename &dataset.=&dataset._&M1. ;
keep DonorCytomegalovirus RecipientCMVStatus &dataset.;
run;
data cmv2;
set cmv;
where &treat.=2;
rename &dataset.=&dataset._&M2. ;
keep DonorCytomegalovirus RecipientCMVStatus &dataset.;
run;


data cmv3;
set cmv;
where &treat.=.;
rename &dataset.=&dataset._all;
keep DonorCytomegalovirus RecipientCMVStatus &dataset.;
run;

proc tabulate data=&safety. out=CMVmissing missing;
class DonorCytomegalovirus RecipientCMVStatus &treat.;
table DonorCytomegalovirus*RecipientCMVStatus, (&treat. all )*(N) ;
run;


data CMVmissing;
set CMVmissing;
if n=. then n=0;
&dataset.=cats(n);
run;


data cmv1_m;
set cmvmissing;
where &treat.=1 & DonorCytomegalovirus=. and  RecipientCMVStatus=.;
rename &dataset.=&dataset._&M1. ;
keep DonorCytomegalovirus RecipientCMVStatus &dataset.;
run;
data cmv2_m;
set cmvmissing;
where &treat.=2 & DonorCytomegalovirus=. and  RecipientCMVStatus=.;
rename &dataset.=&dataset._&M2. ;
keep DonorCytomegalovirus RecipientCMVStatus &dataset.;
run;
data cmv3_m;
set cmvmissing;
where &treat.=. & DonorCytomegalovirus=. and  RecipientCMVStatus=.;
rename &dataset.=&dataset._all;
keep DonorCytomegalovirus RecipientCMVStatus &dataset.;
run;


data CMV;
merge CMV1 CMV2 CMV3;
by DonorCytomegalovirus RecipientCMVStatus ;
run;

data CMV_m;
merge CMV1_m CMV2_m CMV3_m;
by DonorCytomegalovirus RecipientCMVStatus ;
run;

data cmv;
set CMV CMV_m;
run;

proc contents data=cmv;run;
proc contents data=cmv_m;run;


data cmv;
set cmv;
order=30;
if DonorCytomegalovirus=1 and  RecipientCMVStatus=1 then descrip2="+/+ Donor/Recipient ";
if DonorCytomegalovirus=1 and  RecipientCMVStatus=2 then descrip2="+/- Donor/Recipient ";
if DonorCytomegalovirus=2 and  RecipientCMVStatus=1 then descrip2="-/+ Donor/Recipient ";
if DonorCytomegalovirus=2 and  RecipientCMVStatus=2 then descrip2="-/- Donor/Recipient ";
if DonorCytomegalovirus=. and  RecipientCMVStatus=. then descrip2="Missing";
descrip1="CMV status";
run;



data results.baseline_&dataset.;
set 
derived_RecipientAge derived_RecipientAge_bin derived_RecipientAge_cat gender
ethnicity height weight kidneyfailurecause diabetes PeripheralVascularDisease CerebrovascularAccidentStroke
IschaemicHeartDisease Hypertension UrinaryTractInfection UrinaryOutflowProblems
/*RecipientCMVStatus
CMVProphPrescribed*/
smokingstatus MedicationCategory MedicationCategory_nodup dialysismode derived_timesincedialysis
dialysisduration history derived_years_transpt causeoffailure derived_hla_cat Antibodies
FluoresceinIntensity
cmv;
	if order^=19 and order^=20 and &dataset._&M1.=" " & descrip2 ne "Missing"  then &dataset._&M1.="0 (0%)";
	if order^=19 and order^=20 and &dataset._&M2.=" " & descrip2 ne "Missing" then &dataset._&M2.="0 (0%)";
	if order^=19 and order^=20 and &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";

	if (order=19 or  order=20) and &dataset._&M1.=" " & descrip2 ne "Missing"  then &dataset._&M1.="0";
	if (order=19 or  order=20) and &dataset._&M2.=" " & descrip2 ne "Missing" then &dataset._&M2.="0";
	if (order=19 or order=20) and &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0";
count=2;
run;

%MEND;



%Baseline(&efficacy.,derived.concomitant_efficacy,active,placebo);
%Baseline(&safety.,derived.concomitant_safety,1,2);



/*	Donor details		*/
%MACRO baseline_donor(dataset,M1,M2);
%let name=derived_DonorAge;
%let header=Donor Age;
%let order=1;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

%let name=Donorheight;
%let header=Donor Height;
%let order=4;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

	%let name=DonorWeight;
%let header=Donor Weight;
%let order=5;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);


%let name=CreatinineAdmission;
%let header=Creatinine Admission;
%let order=12;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

		%let name=CreatinineDeath; 
%let header=Creatinine Death;
%let order=13;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);


%cat(&dataset.,derived_DonorAge_bin,&treat.,derived_DonorAge_bin, derived_DonorAge_bin,2);
%cat(&dataset.,derived_DonorAge_cat,&treat.,derived_DonorAge_cat, derived_DonorAge_cat,3);

%cat(&dataset.,donorgender,&treat.,donorgender,donorgender,6);
%cat(&dataset.,donorethnicity,&treat.,donorethnicity,donorethnicity,7);
%cat(&dataset.,DonorCauseOfDeath,&treat.,DonorCauseOfDeath,DonorCauseOfDeath,8);
%cat(&dataset.,DonorType,&treat.,DonorType,DonorType,9);
%cat(&dataset.,NRP,&treat.,NRP,NRP,10);
%cat(&dataset.,DonorHypertension,&treat.,DonorHypertension,DonorHypertension,11);


data results.baseline_donor_&dataset.;
set derived_DonorAge derived_DonorAge_bin derived_DonorAge_cat Donorheight Donorweight
donorgender donorethnicity DonorCauseOfDeath DonorType NRP DonorHypertension
CreatinineAdmission  CreatinineDeath
;
	if  &dataset._&M1.=" " & descrip2 ne "Missing"  then &dataset._&M1.="0 (0%)";
	if &dataset._&M2.=" " & descrip2 ne "Missing" then &dataset._&M2.="0 (0%)";
	if &dataset._All=" " & descrip2 ne "Missing" then &dataset._All="0 (0%)";
count=3;
run;




%MEND;
%baseline_donor(&efficacy.,active,placebo);
%baseline_donor(&safety.,1,2);


/*Minimisation tables*/

%cat(&efficacy.,AgeBandAtRandomisation,&treat.,AgeBandAtRandomisation, AgeBandAtRandomisation,1);
%cat(&efficacy., DBDDCDAtRandomisation,&treat.,DBDDCDAtRandomisation, DBDDCDAtRandomisation,2);
%cat(&efficacy.,NRPAtRandomisation,&treat.,NRPAtRandomisation, ,3);
%cat(&efficacy.,DBDDCDNRPBandAtRandomisation,&treat.,DBDDCDNRPBandAtRandomisation, DBDDCDNRPBandAtRandomisation,4);

data results.tableminimisation_efficacy;
set AgeBandAtRandomisation DBDDCDAtRandomisation NRPAtRandomisation DBDDCDNRPBandAtRandomisation;

	if  efficacy_active=" " & descrip2 ne "Missing"  then efficacy_active="0 (0%)";
	if efficacy_placebo=" " & descrip2 ne "Missing" then efficacy_placebo="0 (0%)";
	if efficacy_All=" " & descrip2 ne "Missing" then efficacy_All="0 (0%)";
	run;

%cat(&safety.,AgeBandAtRandomisation,&treat.,AgeBandAtRandomisation, AgeBandAtRandomisation,1);
%cat(&safety., DBDDCDAtRandomisation,&treat.,DBDDCDAtRandomisation, DBDDCDAtRandomisation,2);
%cat(&safety.,NRPAtRandomisation,&treat.,NRPAtRandomisation, NRPAtRandomisation,3);
%cat(&safety.,DBDDCDNRPBandAtRandomisation,&treat.,DBDDCDNRPBandAtRandomisation, DBDDCDNRPBandAtRandomisation,4);

data results.tableminimisation_safety;
set AgeBandAtRandomisation DBDDCDAtRandomisation NRPAtRandomisation DBDDCDNRPBandAtRandomisation;

	if safety_active=" " & descrip2 ne "Missing"  then safety_active="0 (0%)";
	if safety_placebo=" " & descrip2 ne "Missing" then safety_placebo="0 (0%)";
	if safety_All=" " & descrip2 ne "Missing" then safety_All="0 (0%)";
run;
