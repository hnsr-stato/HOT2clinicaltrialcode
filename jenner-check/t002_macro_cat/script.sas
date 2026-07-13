/*************************************************************************************
* HOT2 Final Report 'Macros for table construction.sas' - %cat macro
* Macro to create categorical descriptive-table entries (n percent).
* Reproduced verbatim and exercised here with a small caller.
*************************************************************************************/

/* Macro for Categorical variables*/
%MACRO cat(dataset, var,group, id,descrip1,number);
proc freq data=&dataset ;
table &var*&group /  out=&id outpct; /*Summary stats by group*/
table &var / out=temp; /*Summary stats overall*/
run;
/*Manipulate data to obtain n (%)*/
data &id;
	set &id;
	percent2=pct_col/100;
	per=put(percent2, percent10.0); /*I have used percentages here without decimal places but could use percent10.1 for example*/
	n=cats(count) ;
	n2=cats("(",per,")");
	comb=catx( " ", n, n2);
	if n2="()" then comb=put(n,4.);
run;
data temp;
	set temp;
	percent2=PERCENT/100;
	per=put(percent2, percent10.0);
	n=cats(count) ;
	n2=cats("(",per,")");
	&dataset._All=catx( " ", n, n2);
	if n2="()" then &dataset._All=put(n,4.);
run;
/*Keep derived variables*/
data temp;
	set temp (keep=&var &dataset._All);
run;
data &id;
	set &id (keep=&var comb &group);
run;
/*Transpose data to have the treatment groups as columns*/
proc transpose data=&id out=&id prefix=&dataset._;
	ID &group;
	by  &var;
	var comb;
run;
/*Combine the data by group and overall*/
data &id;
	merge &id temp;
	by &var;
run;
data &id;
	set &id;
	length descrip2 $80;
	length descrip1 $80;
	descrip2=vvalue(&var);
	descrip1="&descrip1";
	order=&number;
run;

data &id;
	set &id;
	drop &var _NAME_;
	order_miss=_n_;
	if descrip2=" " then do; descrip2="Missing"; order_miss=99;end;
run;
/*Sort data to missing comes last*/
proc sort data=&id;
by order_miss;
run;
%MEND;

/* Caller, mirroring '5. Primary analysis.sas':
   n (%) of delayed graft function by randomised treatment group. */
%cat(&dataset., Derived_dgf, &treat., Derived_dgf, Derived_dgf, 1);

proc print data=Derived_dgf noobs;
  var descrip1 descrip2 efficacy_1 efficacy_2 efficacy_All order;
run;
