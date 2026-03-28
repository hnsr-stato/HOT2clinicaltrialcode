
*************************************************************************
* Edinburgh University - ECTU											*
*																		*
* HOT2 Final Report '4. Surgical procedure.sas' 					*
* Hannah Ensor 11/05/2021 												*
* This programme creates the datasets for section 4.4 of the  report 	*
* changes:																*
************************************************************************;



%let name=derived_WarmIschaemiaTime;
%let header=WarmIschaemiaTime;
%let order=1;


data temp;
set &efficacy.;
where DonorType=2; 
run;
%cont_surgery(temp,efficacy, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,hhmm., &header , ,&order);

%cat(temp,HypothermicMachinePerfusion,&treat.,HypothermicMachinePerfusion, HypothermicMachinePerfusion,2);
data HypothermicMachinePerfusion;
set HypothermicMachinePerfusion;
rename temp_active=efficacy_active temp_placebo=efficacy_placebo temp_all=efficacy_all; 
run;

%let name=derived_ColdIschaemiaTime;
%let header=ColdIschaemiaTime;
%let order=3;

%cont_surgery(&efficacy.,efficacy, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,hhmm., &header , ,&order);


data results.Surgical_retrieval;
set derived_WarmIschaemiaTime	HypothermicMachinePerfusion derived_ColdIschaemiaTime
;
	if  efficacy_active=" " & descrip2 ne "Missing"  then efficacy_active="0 (0%)";
	if efficacy_placebo=" " & descrip2 ne "Missing" then efficacy_placebo="0 (0%)";
	if efficacy_All=" " & descrip2 ne "Missing" then efficacy_All="0 (0%)";
count=3;
run;


/*Operative */

%cat(&efficacy.,DualKidneyTransplant,&treat.,DualKidneyTransplant,DualKidneyTransplant ,1);

%let name=derived_WarmIschTime2 ;
%let header=derived_SecondWarmIschaemiaTime ;
%let order=2;

%cont_surgery(&efficacy.,efficacy, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,hhmm., &header , ,&order);


%let name=derived_surgeryDuration ;
%let header=derived_surgeryDuration;
%let order=3;

%cont_surgery(&efficacy.,efficacy, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,hhmm., &header , ,&order);


	
%let name=MinimumBPSystolic;
%let header=MinimumBPSystolic;
%let order=4;

%cont_surgery(&efficacy.,efficacy, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

	
%let name=MinimumBPDiastolic;
%let header=MinimumBPDiastolic;
%let order=5;

%cont_surgery(&efficacy.,efficacy, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);


%cat(&efficacy.,Transfusion,&treat.,Transfusion, Transfusion,6);


data results.Surgical_operative;
set DualKidneyTransplant derived_WarmIschTime2 derived_surgeryDuration  MinimumBPSystolic
MinimumBPDiastolic Transfusion
;
	if  efficacy_active=" " & descrip2 ne "Missing"  then efficacy_active="0 (0%)";
	if efficacy_placebo=" " & descrip2 ne "Missing" then efficacy_placebo="0 (0%)";
	if efficacy_All=" " & descrip2 ne "Missing" then efficacy_All="0 (0%)";
count=4;
run;
