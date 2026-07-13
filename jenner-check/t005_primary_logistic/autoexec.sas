/* cap input rows for the captured run */
options obs=100;

/* Global macro vars the report pipeline sets before the primary analysis */
%let treat=allocatedtreatment;
%let efficacy=efficacy;
%let dataset=efficacy;

/* Mock efficacy-shaped analysis dataset for the primary outcome: binary
   delayed graft function (derived_dgf, 0/1) by randomised treatment group
   (allocatedtreatment, 1/2), with an assessment flag, standing in for
   derived.hot2_efficacy so the primary-outcome logistic model can run in
   isolation. */
data efficacy;
  input allocatedtreatment derived_dgf assess;
  datalines;
1 0 1
1 0 1
1 1 1
1 0 1
1 1 1
1 0 1
1 0 1
1 1 1
1 0 1
1 0 1
1 0 1
1 1 1
2 1 1
2 1 1
2 0 1
2 1 1
2 1 1
2 0 1
2 1 1
2 1 1
2 0 1
2 1 1
2 1 1
2 0 1
;
run;
