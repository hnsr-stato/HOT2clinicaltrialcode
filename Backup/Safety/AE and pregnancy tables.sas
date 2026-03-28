*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report 'AE and Pregnancy tables.sas'		*
* Hannah Ensor 								*
* This programme codes the descriptive tables:			*
*********************************************************;


ods pdf startpage=now;
title1 font=arial height=12pt  "HOT2 - FINAL REPORT";
Title2 J=L font=arial color=darkblue height=12pt "7. Safety.";


Title3 J=L font=arial color=darkblue height=12pt "Table 7.1. Adverse Events";
Title4 J=L font=arial color=darkblue height=12pt "Table 7.1.1 Adverse Events Summaries";

proc format;
value head
1= "Participants with at least one AE (n)"
2="Number of AEs (n)"
3="Severity for AEs (n)"
4="Causality for AEs (n)"
5="Expectedness for AEs (n)"
6="Outcome for AEs (n)"
7="MEDra coding for AEs (n)"
;
run;



proc report data=results.AE_tables;

	column 	order descrip2  N1
				;


	define N1 / "#S={ fontfamily=arial FONT_WEIGHT=bold} N" center ;

	Define order		/   group  " " order=data format=head.  ;
	Define  descrip2	/   " "   left style=[leftmargin=.15in] ;
*	DEFINE subtitle /   group noprint " " order=data  ;


/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "All SAE were requested from ACCORD and had there been any of these any required changes to the database #n
to align with this report would have been made. There was technically one SAE that was reported to ACCORD #n
but this was done in error. Since the protocol states that only AEs within 7 days post randomisation have to #n
be reported. Therefore, this was not recorded in the database.

";
	endcomp;
	footnote1 J=L "Date Produced: ";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
;	
run;






ods pdf startpage=now;



Title4 J=L font=arial color=darkblue height=12pt "Table 7.1.2 Adverse Events Listings";


proc report data=adverse
style(report)={font_size=2pt cellpadding=1}
		list missing  nowindows CONTENTS="" ;
	column  meddracode participantid &treat. adverseeventdesc startd assessd resolvedd severity causality expectedness outcome seriousbreach
				;
	define participantid / "Participant ID" center;
	define &treat. / "Treatment allocation" center ;
	define adverseeventdesc  / "Event description" center WIDTH=50;
	define startd / "#S={ fontfamily=arial FONT_WEIGHT=bold} Start date" center ;
	define assessd / "#S={ fontfamily=arial FONT_WEIGHT=bold} Date of assessment" center ;
	define resolvedd / "#S={ fontfamily=arial FONT_WEIGHT=bold} Date resolved" center ;
	define severity / "#S={ fontfamily=arial FONT_WEIGHT=bold} Severity" center format=masterlistaeseverity. ;
	define causality  / "#S={ fontfamily=arial FONT_WEIGHT=bold} Causality" center format=masterlistaecausality.;
	define expectedness / "#S={ fontfamily=arial FONT_WEIGHT=bold} Expectedness" center format=masterlistexpected.;
	define outcome/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Outcome" center format=masterlistaeoutcome.;
	define seriousbreach/ "#S={ fontfamily=arial FONT_WEIGHT=bold} Breach" center format=masterlistyn.;



	Define meddracode		/   group  "MedDRA code" order=data  format=masterlistmeddracode.;
/*Include footnotes directly below table rather than end of the page*/
compute after _page_ ;
			LINE @2 "All SAE were requested from ACCORD and had there been any of these any required changes to the database #n
to align with this report would have been made. There was technically one SAE that was reported to ACCORD #n
but this was done in error. Since the protocol states that only AEs within 7 days post randomisation have to #n
be reported. Therefore, this was not recorded in the database.";
	endcomp;
	footnote1 J=L "Date Produced: &sysdate9.";
	footnote2 J=L "Output created using SAS version 9.4" J=R '-- #{thispage} --';
	
;	
run;



ods pdf startpage=now;
Title2 J=L font=arial color=darkblue height=12pt "7. Safety.";
Title3 J=L font=arial color=darkblue height=12pt "Table 7.2. Pregnacy test results for those with child bearing potential";




proc  print data=pregnancy label;
var participantid  participantno ChhildbearingPotential visitid test PregnancyTestResult;
label participantid ="Participant Id"  participantno="Participant Number" ChhildbearingPotential="Child bearing potential" visitid="Visit" test="Date of test" PregnancyTestResult="Result of pregnancy test";
format	ChhildbearingPotential masterlistyn. visitid masterlistvisit. 	PregnancyTestResult MasterListPregTest.;
run;




