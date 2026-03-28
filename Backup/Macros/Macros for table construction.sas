
*************************************************************************************
* Edinburgh University - ECTU											  			*
* HOT2 Final Report 'Macros for table construction.sas' 							*
* Hannah Ensor 												 	  		*
* This is a macro to create discriptive table entries											*
*************************************************************************************;




/*Macro for Continuous Variables*/
%MACRO cont(data, var, group,column, id, n, mean, sd, median,Q1, Q3,min,max, format,descrip1,descrip2, number);
ods output table=&id;
proc tabulate data=&data format=5.1 missing; 
	class &group;
	var &var;
	table &var*(N MEAN STDDEV MEDIAN Q1 Q3 min max), &group; /*Summary stats by group*/
	table &var*(N MEAN STDDEV MEDIAN Q1 Q3 min max);	/*Summary stats overall*/
run;
/*Manipulate the data to combine mean with SD, and median with IQR etc*/
data &id;
	set &id;
	if &group=. then &group=&column.;
	std=cats("(",put(&sd,&format),")");
	combmean=catx( "", put(&mean,&format),std);
	q1=cats('[', put(&Q1,&format));
	q3=cats(put(&Q3,&format),']');
	iqr=catx(", ",q1,q3);
	combmed=catx( " ", put(&median,&format), iqr);
	combn=catx("",put(&n,5.0));
	minmax=catx(", ",put(&min,&format),put(&max,&format));
	
run;
/*Keep only the derived variables*/
data &id;
	set &id (keep=combn combmean combmed minmax &group);
run;
/*Transpose the data so that we have the randomised groups as columns*/
proc transpose data=&id out=&id prefix=&dataset._;
	ID &group;
	var combn combmean combmed minmax;
run;
data &id;
	set &id;
	length descrip2 $80;
	length descrip1 $80;
	if _name_="combn" then descrip2="N";
	if _name_="combmean" then descrip2="Mean (SD)";
	if _name_="combmed" then descrip2="Median [Q1, Q3]";
	if _name_="minmax" then descrip2="Min, Max";
	descrip1="&descrip1";
	order=&number;
run;
data &id;
	set &id (rename=(&dataset._&column=&dataset._All));
	drop _NAME_;
run;
%MEND;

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


%MACRO catconsort(data, var,group, id,descrip1,number);
proc freq data=&data ;
table &var*&group /  out=&id outpct; /*Summary stats by group*/
table &var / out=temp; /*Summary stats overall*/
run;	
/*Manipulate data to obtain n (%)*/
data &id;
	set &id;
	percent2=pct_col/100;
	per=put(percent2, percent10.0); /*I have used percentages here without decimal places but could use percent10.1 for example*/
	comb=cats(count) ;
run;
data temp;
	set temp;
	percent2=PERCENT/100;
	per=put(percent2, percent10.0); 
	&dataset._All=cats(count) ;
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



/*Macro for Continuous Variables*/
%MACRO cont_surgery(data,datasetname, var, group,column, id, n, mean, sd, median,Q1, Q3,min,max, format,descrip1,descrip2, number);
ods output table=&id;
proc tabulate data=&data format=5.1 missing; 
	class &group;
	var &var;
	table &var*(N MEAN STDDEV MEDIAN Q1 Q3 min max), &group; /*Summary stats by group*/
	table &var*(N MEAN STDDEV MEDIAN Q1 Q3 min max);	/*Summary stats overall*/
run;
/*Manipulate the data to combine mean with SD, and median with IQR etc*/
data &id;
	set &id;
	if &group=. then &group=&column.;
	std=cats("(",put(&sd,&format),")");
	combmean=catx( "", put(&mean,&format),std);
	q1=cats('[', put(&Q1,&format));
	q3=cats(put(&Q3,&format),']');
	iqr=catx(", ",q1,q3);
	combmed=catx( " ", put(&median,&format), iqr);
	combn=catx("",put(&n,5.0));
	minmax=catx(", ",put(&min,&format),put(&max,&format));
	
run;
/*Keep only the derived variables*/
data &id;
	set &id (keep=combn combmean combmed minmax &group);
run;
/*Transpose the data so that we have the randomised groups as columns*/
proc transpose data=&id out=&id prefix=&datasetname._;
	ID &group;
	var combn combmean combmed minmax;
run;
data &id;
	set &id;
	length descrip2 $80;
	length descrip1 $80;
	if _name_="combn" then descrip2="N";
	if _name_="combmean" then descrip2="Mean (SD)";
	if _name_="combmed" then descrip2="Median [Q1, Q3]";
	if _name_="minmax" then descrip2="Min, Max";
	descrip1="&descrip1";
	order=&number;
run;
data &id;
	set &id (rename=(&datasetname._&column=&datasetname._All));
	drop _NAME_;
run;
%MEND;
