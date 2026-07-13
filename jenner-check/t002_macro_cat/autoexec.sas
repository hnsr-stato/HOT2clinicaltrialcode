/* cap input rows for the captured run */
options obs=100;

/* Global macro vars the report pipeline sets before calling %cat */
%let treat=allocatedtreatment;
%let dataset=efficacy;

/* Mock efficacy-shaped analysis dataset: delayed graft function (derived_dgf)
   by randomised treatment group, standing in for derived.hot2_efficacy so the
   %cat categorical-table macro can run in isolation. */
data efficacy;
  input allocatedtreatment Derived_dgf;
  datalines;
1 0
1 0
1 1
1 2
1 0
1 1
1 2
1 0
1 1
1 0
2 0
2 1
2 1
2 2
2 0
2 1
2 0
2 2
2 1
2 0
;
run;
