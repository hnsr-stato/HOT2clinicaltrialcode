*******************************************************
* Edinburgh University - ECTU
*
* HOT2 Final Report 'Formats.sas' (format value block)
* Formats for HOT2 Final analysis
*******************************************************;

/* Format library redirected from the external 04_Formats libname to WORK */
proc format library=work ;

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

/* Show the compiled formats were created */
proc format library=work fmtlib;
   select hla_cat age_cat function dgf_cat DBDDCDNRPrand;
run;
