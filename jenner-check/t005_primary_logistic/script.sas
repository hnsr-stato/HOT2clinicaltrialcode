/*********************************************************
* HOT2 Final Report '5. Primary outcome.sas'
* This programme analyses the primary outcome (delayed graft function)
* by randomised treatment group: an assessment cross-tab, a logistic
* regression of DGF on treatment, and the odds-ratio / p-value table.
* Primary-analysis core reproduced; exercised in isolation.
*********************************************************/

proc tabulate data= &efficacy. missing;
class assess;
table  assess all;
run;


proc logistic data=&efficacy. descending ;
class  derived_dgf &treat. ;
model derived_dgf =&treat. / ;
ods output  oddsratios =p1 parameterestimates=p2 ClassFreq=p3;
run;


data p2_2;
set p2;
where ClassVal0="Active";
keep WaldChiSq ProbChiSq;
run;

data results_primary_table;
merge p1 p2_2;
if effect="AllocatedTreatment Active vs Placebo" then effect="Active vs Placebo";
run;

proc print data=p1 noobs; run;
proc print data=results_primary_table noobs; run;
