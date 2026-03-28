*************************************************************************
* Edinburgh University - ECTU											*
*																		*
* HOT2 Final Report '3. Deviations and adherence.sas' 					*
* Hannah Ensor 11/05/2021 												*
* This programme creates the datasets for section 4.3 of the  report 	*
* changes:																*
************************************************************************;

/*		Deviations and violations		*/


data results.deviations;
set rawdata.ext_deviations ;
d_received=datepart(datereceived);
 capa = translate(capa, '. ', '0D'x);
 capa = translate(capa, '. ', '0A'x);
 description= translate(description, '. ', '0D'x);
 description= translate(description, '. ', '0A'x);
format d_received date9. ;
run;


data results.violations;
set rawdata.ext_violations ;
d_received=datepart(dateireceived);
 description= translate(description, '. ', '0D'x);
 description= translate(description, '. ', '0A'x);
 action= translate(action, '. ', '0D'x);
 action= translate(action, '. ', '0A'x);
format d_received date9. ;
run;

proc contents DATA =rawdata.ext_violations ;run;

/* Infusion */

%MACRO infusion(dataset,M1,M2);

%cat(&dataset.,derived_infusion,&treat.,derived_infusion, derived_infusion,1);

%let name=infusion1totalvolume; 
%let header=infusion1totalvolume;
%let order=2;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

data temp2;
set &dataset.;
where (infusion1complete=2 or infusion1complete=.);
rename infusion1totalvolume=infusion1totalvolume_NC;
run;

%let name=infusion1totalvolume_NC; 
%let header=infusion1totalvolume;
%let order=3;

%cont(temp2, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

data temp3;
set &dataset.;
where (infusion1complete=1);
rename infusion1totalvolume=infusion1totalvolume_C;
run;

%let name=infusion1totalvolume_C; 
%let header=infusion1totalvolume;
%let order=4;

%cont(temp3, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);


%let name=infusion1tv_d2; 
%let header=infusion1tv_d2;
%let order=5;

%cont(&dataset., &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);

data temp4;
set &dataset.;
where (infusion1complete_d2=2 or infusion1complete_d2=.);
rename infusion1tv_d2=infusion1tv_d2_NC;
run;

%let name=infusion1tv_d2_NC; 
%let header=infusion1tv_d2;
%let order=6;

%cont(temp4, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);


data temp5;
set &dataset.;
where (infusion1complete_d2=1);
rename infusion1tv_d2=infusion1tv_d2_C;
run;

%let name=infusion1tv_d2_C; 
%let header=infusion1tv_d2;
%let order=7;

%cont(temp5, &name,&treat.,3, &name,&name._n,&name._mean, &name._stddev,&name._median,
	&name._q1,&name._q3,&name._min,&name._max,5.1, &header , ,&order);



data results.infusion_&dataset.;
set derived_infusion
infusion1totalvolume
infusion1totalvolume_NC
infusion1totalvolume_C

infusion1tv_d2
infusion1tv_d2_NC
infusion1tv_d2_C
;
	if &dataset._&M1.=" " & descrip2 ne "Missing"  
and descrip2^="N" and descrip2^="Mean (SD)" and descrip2^="Median [Q1, Q3]" and descrip2^="Min, Max" then &dataset._&M1.="0 (0%)";
	if (&dataset._&M1.=" " or &dataset._&M1.="" or &dataset._&M1.="[, ]" or &dataset._&M1.="()")  & descrip2 ne "Missing"  and descrip2^="N" then &dataset._&M1.="-";


	if &dataset._&M2.=" " & descrip2 ne "Missing"  
and descrip2^="N" and descrip2^="Mean (SD)" and descrip2^="Median [Q1, Q3]" and descrip2^="Min, Max" then &dataset._&M2.="0 (0%)";
	if (&dataset._&M2.=" " or &dataset._&M2.="[, ]" or &dataset._&M2.="()")  & descrip2 ne "Missing"  and descrip2^="N" then &dataset._&M2.="-";


	if &dataset._all=" " & descrip2 ne "Missing"  
and descrip2^="N" and descrip2^="Mean (SD)" and descrip2^="Median [Q1, Q3]" and descrip2^="Min, Max" then &dataset._all="0 (0%)";
	if (&dataset._all=" " OR &dataset._all="[, ]" or &dataset._all="()")  & descrip2 ne "Missing"  and descrip2^="N" then &dataset._all="-";



count=10;
run;



%MEND;

%Infusion(&efficacy.,active, placebo);

data results.infusion_efficacy;
set results.infusion_efficacy;
	if efficacy_placebo="" and descrip2="N" then efficacy_placebo="0";
	if efficacy_active="" and descrip2="N" then efficacy_active="0";
run;

%Infusion(&safety.,1,2);




data results.unblinding;
set &efficacy. ;
drand=datepart(whenrandomised);
dunbl=datepart(whenunblinded);
ddeath=datepart(date_of_death);
format drand date9. dunbl date9. ddeath date9.;
run;

