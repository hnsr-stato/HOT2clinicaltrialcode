
%MACRO SF36(indata,outdata, timepoint,timepointname);
*********************************************************;
** /** RENAME ITEMS TO UTILISE CODE FROM WEB**/
*********************************************************;
data TEMP1; 
set &indata;

RENAME
		SF36_1_&timepoint.   = I1		SF36_2_&timepoint.   = I2		SF36_3a_&timepoint.  = I3		
		SF36_3b_&timepoint.  = I4		SF36_3c_&timepoint.  = I5		SF36_3d_&timepoint.  = I6
		SF36_3e_&timepoint.  = I7		SF36_3f_&timepoint.  = I8		SF36_3g_&timepoint.  = I9		
		SF36_3h_&timepoint.  = I10		SF36_3i_&timepoint.  = I11		SF36_3j_&timepoint.  = I12
		SF36_4a_&timepoint.  = I13		SF36_4b_&timepoint.  = I14		SF36_4c_&timepoint.  = I15		
		SF36_4d_&timepoint.  = I16		SF36_5a_&timepoint.  = I17		SF36_5b_&timepoint.  = I18
		SF36_5c_&timepoint.  = I19		SF36_6_&timepoint.   = I20		SF36_7_&timepoint.   = I21		
		SF36_8_&timepoint.   = I22		SF36_9a_&timepoint.  = I23		SF36_9b_&timepoint.  = I24
		SF36_9c_&timepoint.  = I25		SF36_9d_&timepoint.  = I26		SF36_9e_&timepoint.  = I27		
		SF36_9f_&timepoint.  = I28		SF36_9g_&timepoint.  = I29		SF36_9h_&timepoint.  = I30
		SF36_9i_&timepoint.  = I31		SF36_10_&timepoint.  = I32		SF36_11a_&timepoint. = I33		
		SF36_11b_&timepoint. = I34		SF36_11c_&timepoint. = I35		SF36_11d_&timepoint. = I36 ;

keep
SF36_1_&timepoint. SF36_2_&timepoint. SF36_3a_&timepoint. SF36_3b_&timepoint. SF36_3c_&timepoint.
SF36_3d_&timepoint. SF36_3e_&timepoint. SF36_3f_&timepoint. SF36_3g_&timepoint. SF36_3h_&timepoint. SF36_3i_&timepoint. SF36_3j_&timepoint.  
SF36_4a_&timepoint. SF36_4b_&timepoint. SF36_4c_&timepoint. SF36_4d_&timepoint. SF36_5a_&timepoint. SF36_5b_&timepoint.
SF36_5c_&timepoint. SF36_6_&timepoint. SF36_7_&timepoint. SF36_8_&timepoint. SF36_9a_&timepoint. SF36_9b_&timepoint.
SF36_9c_&timepoint. SF36_9d_&timepoint. SF36_9e_&timepoint. SF36_9f_&timepoint. SF36_9g_&timepoint.
SF36_9h_&timepoint. SF36_9i_&timepoint. SF36_10_&timepoint. SF36_11a_&timepoint. SF36_11b_&timepoint. 
SF36_11c_&timepoint. SF36_11d_&timepoint.  participantid;

run;

*********************************************************;
** CODE OUT-OF-RANGE VALUES TO MISSING;
*********************************************************;
data TEMP2; 
set TEMP1;
	ARRAY PT3 I3-I12;
	DO OVER PT3;
		IF PT3 NOT IN (1,2,3) THEN PT3=.;
	END;

	ARRAY PT5 I1 I2 I13-I20 I22-I36;
	DO OVER PT5;
		IF PT5 NOT IN (1,2,3,4,5) THEN PT5=.;
	END;

	IF I21 NOT IN (1,2,3,4,5,6) THEN I21=.;
run;
*********************************************************;

*********************************************************;
data TEMP3; 
set TEMP2;
* KEEP AS IS: I2-I19, I24, I25, I28, I29, I31, I32, I33, I35;
*********************************************************;

***************************************************************************;
** WHEN NECESSARY, REVERSE CODE ITEMS SO A HIGHER SCORE MEANS BETTER HEALTH;
***************************************************************************;
IF I21=1 THEN RI21=6.0; ELSE
IF I21=2 THEN RI21=5.4; ELSE
IF I21=3 THEN RI21=4.2; ELSE
IF I21=4 THEN RI21=3.1; ELSE
IF I21=5 THEN RI21=2.2; ELSE
IF I21=6 THEN RI21=1.0; 

IF I21>. THEN DO;
IF I22=1 & I21 =1 THEN RI22=6; ELSE
IF I22=1 & I21>=2 THEN RI22=5; ELSE
IF I22=2 & I21>=1 THEN RI22=4; ELSE
IF I22=3 & I21>=1 THEN RI22=3; ELSE
IF I22=4 & I21>=1 THEN RI22=2; ELSE
IF I22=5 & I21>=1 THEN RI22=1;
END;
ELSE IF I21=. THEN DO;
IF I22=1 THEN RI22=6.0 ; ELSE
IF I22=2 THEN RI22=4.75; ELSE
IF I22=3 THEN RI22=3.5 ; ELSE
IF I22=4 THEN RI22=2.25; ELSE
IF I22=5 THEN RI22=1.0 ; 
END;

IF I1=1 THEN RI1=5.0; ELSE
IF I1=2 THEN RI1=4.4; ELSE
IF I1=3 THEN RI1=3.4; ELSE
IF I1=4 THEN RI1=2.0; ELSE
IF I1=5 THEN RI1=1.0; 

ARRAY CAT5     I20  I23  I26  I27  I30  I34  I36 ;
ARRAY RCAT5   RI20 RI23 RI26 RI27 RI30 RI34 RI36;
DO OVER CAT5;
IF CAT5=1 THEN RCAT5=5; ELSE
IF CAT5=2 THEN RCAT5=4; ELSE
IF CAT5=3 THEN RCAT5=3; ELSE
IF CAT5=4 THEN RCAT5=2; ELSE
IF CAT5=5 THEN RCAT5=1;
END;


*****************************************************************;
** RE-CODE ITEMS TO 0-100- EXCEPT I2;
*****************************************************************;
ARRAY FIVEPT RI1  I13-I16 
      I17-I19 
      RI20  
      RI23 I24 I25 RI26 RI27 I28 I29 RI30 I31 
      I32 
      I33 RI34 I35 RI36
     ;

ARRAY SIXPT RI21 RI22;

ARRAY THREEPT I3-I12;
          
DO OVER FIVEPT;
FIVEPT=(FIVEPT-1)*25;
END;

DO OVER SIXPT;
SIXPT=(SIXPT-1)*20;
END;

DO OVER THREEPT;
THREEPT=(THREEPT-1)*50;
END;          

** CREATE SCALES;

PHYFUN10=MEAN(I3,I4,I5,I6,I7,I8,I9,I10,I11,I12);
ROLEP4=MEAN(I13,I14,I15,I16);
SFPAIN2=MEAN(RI21,RI22);
SFGENH5=MEAN(RI1,I33,RI34,I35,RI36);
ENFAT4=MEAN(RI23,RI27,I29,I31);
SOCFUN2=MEAN(RI20,I32);
ROLEE3=MEAN(I17,I18,I19);
EMOT5=MEAN(I24,I25,RI26,I28,RI30);

label phyfun10="Physical functioning";
label rolep4="Role physical";
label sfpain2="Bodily pain";
label sfgenh5="General health";
label enfat4="Vitality";
label socfun2="Social functioning";
label rolee3="Role emotional";
label emot5="Mental health";


** APPLY OPTION THAT REQUIRES AT LEAST HALF OF ITEMS IN A SCALE TO BE PRESENT 
   IN ORDER THAT THE SCALE BE NON-MISSING;
** NEED AT LEAST HALF (OR HALF + 1 FOR SCALES WITH ODD # OF ITEMS) OF ITEMS PRESENT, 
   ELSE SET SCALE TO MISSING;

IF N(OF I3,I4,I5,I6,I7,I8,I9,I10,I11,I12) <=4 THEN PHYFUN10=.;
IF N(OF I13,I14,I15,I16)                  <=1 THEN ROLEP4  =.;
 IF N(OF RI21,RI22)                      <=0 THEN SFPAIN2 =.;
IF N(OF RI1,I33,RI34,I35,RI36)            <=2 THEN SFGENH5 =.;
IF N(OF RI23,RI27,I29,I31)                <=1 THEN ENFAT4  =.;
 IF N(OF RI20,I32)                       <=0 THEN SOCFUN2 =.;
IF N(OF I17,I18,I19)                      <=1 THEN ROLEE3  =.;
IF N(OF I24,I25,RI26,I28,RI30)            <=2 THEN EMOT5   =.;
/*
NEED TO CHECK FOR MISSINGNESS HERE AND ADAPT BELOW AS NEEDED
*/

run;

*****************************************************************;
*** NEMC PHYSICAL AND MENTAL HEALTH COMPOSITE - SF36 ************;
*****************************************************************;
data temp4;
set temp3;
*** 1) Transform SF-36 scores (NEMC Scoring) to z-scores; ******* ;
***    1998 US general population means and SDs are used here ** ;
***    (not age/gender based) *********************************** ;

   PF_Z = (PHYFUN10 - 83.29094) / 23.75883 ;
   RP_Z = (ROLEP4   - 82.50964) / 25.52028 ;
   BP_Z = (SFPAIN2  - 71.32527) / 23.66224 ;
   GH_Z = (SFGENH5  - 70.84570) / 20.97821 ;
   MH_Z = (EMOT5    - 74.98685) / 17.75604 ;
   RE_Z = (ROLEE3   - 87.39733) / 21.43778 ;
   SF_Z = (SOCFUN2  - 84.30250) / 22.91921 ;
   VT_Z = (ENFAT4   - 58.31411) / 20.01923 ;


*** 3) Create physical and mental health composite scores: **********;
***    Multiply z-scores by varimax-rotated factor scoring **********;
***    coefficients and sum the products ****************************;

*** NOTE: Aggregates are missing if any subscale score is missing - Qualitymetric has
    a missing data estimator (MDE) product that will allow scoring of aggregates
    when 1 or more subscales are missing.
    See: http://www.qualitymetric.com/products/SFScoring/ScoringMDE.aspx for 
    more information. ;
    
   AGG_PHYS = (PF_Z * 0.42402) + (RP_Z * 0.35119) + (BP_Z * 0.31754) +
              (GH_Z * 0.24954) + (MH_Z * -.22069) + (RE_Z * -.19206) +
              (SF_Z * -.00753) + (VT_Z * 0.02877);
              
   AGG_MENT = (PF_Z * -.22999) + (RP_Z * -.12329) + (BP_Z * -.09731) +
              (GH_Z * -.01571) + (MH_Z * 0.48581) + (RE_Z * 0.43407) +
              (SF_Z * 0.26876) + (VT_Z * 0.23534);

   label agg_phys = "physical health - SF36 (raw)";
   label agg_ment = "mental health - SF36 (raw)";

IF N(OF PF_Z, RP_Z, BP_Z, GH_Z, MH_Z, RE_Z, SF_Z, VT_Z ) <7 AND PF_Z NE . THEN AGG_PHYS=.;
IF N(OF PF_Z, RP_Z, BP_Z, GH_Z, MH_Z, RE_Z, SF_Z, VT_Z ) <7 AND MH_Z NE . THEN AGG_MENT=.;


*** 3) Transform composite and scale scores to T-scores: ****** ;

   IF AGG_PHYS NE . THEN AGG_PHYS_T = 50 + (AGG_PHYS * 10);
   IF AGG_MENT NE . THEN AGG_MENT_T = 50 + (AGG_MENT * 10);
     
PF_T		= 50 + ( PF_Z* 10);
RP_T 		= 50 + (RP_Z * 10);
BP_T 		= 50 + (BP_Z * 10);
GH_T 		= 50 + (GH_Z * 10);
VT_T 		= 50 + (VT_Z * 10);
SF_T 		= 50 + (SF_Z * 10);
RE_T 		= 50 + (RE_Z * 10);
MH_T 		= 50 + (MH_Z * 10);

   
keep participantid AGG_PHYS_T AGG_MENT_T PF_T RP_T BP_T GH_T VT_T SF_T RE_T MH_T ;
run;

data &outdata;
set temp4;
RENAME 
	AGG_PHYS_T		= PCS_&timepointname.
	AGG_MENT_T 		= MCS_&timepointname.
	PF_T 			= PF_&timepointname.
	RP_T 			= RP_&timepointname.	
	BP_T 			= BP_&timepointname.
	GH_T 			= GH_&timepointname.
	VT_T 			= VT_&timepointname.
	SF_T 			= SF_&timepointname.
	RE_T 			= RE_&timepointname.
	MH_T 			= MH_&timepointname.;

label	AGG_PHYS_T		= "SF36 PCS T-score at &timepointname."
		AGG_MENT_T 		= "SF36 MCS T-score at &timepointname."
		PF_T 			= "Physical functioning T-score at &timepointname."
		RP_T 			= "Role physical T-score at &timepointname."		
		BP_T 			= "Bodily pain T-score at &timepointname."
		GH_T 			= "General health T-score at &timepointname."
		VT_T 			= "Vitality T-score at &timepointname."
		SF_T 			= "Social functioning T-score at &timepointname."
		RE_T 			= "Role emotional T-score at &timepointname."
		MH_T 			= "Mental health T-score at &timepointname.";

run;


   /*
*****************************************************************;
*** PHYSICAL and MENTAL HEALTH FACTORS **************************;
*****************************************************************;

*** 1) Derive z-scores using age/gender adjusted US general *****;
***    population means and SDs, then multiply each z-score by *;
***    oblique factor scoring coefficient and sum the products **;

*** Feb 2007: oblique factor scoring coeffs come from:

**  Farivar, S. S., Cunningham, W. E., & Hays, R. D. (in press).
    Correlated physical and mental health summary scores for the
    SF-36 and SF-12 Health Survey, V.1., Journal of Health and
    Quality of Life Outcomes.
;

  FFM1=   0.19868 * (PHYFUN10 - 79.9348918)/ 22.709038+
          0.31059 * (ROLEP4   - 76.2860947)/ 34.945958+
          0.22602 * (SFPAIN2  - 72.6616442)/ 23.807217+
          0.19548 * (SFGENH5  - 69.3384676)/ 20.141323+
         -0.03009 * (EMOT5    - 74.6684030)/ 18.209059+
          0.02738 * (ROLEE3   - 79.9677043)/ 34.229373+
          0.10511 * (SOCFUN2  - 82.1785891)/ 23.568127+
          0.13093 * (ENFAT4   - 59.5636224)/ 21.334831;

  FFM2=  -0.01520 * (PHYFUN10 - 79.9348918)/ 22.709038+ 
          0.03496 * (ROLEP4   - 76.2860947)/ 34.945958+
          0.04327 * (SFPAIN2  - 72.6616442)/ 23.807217+
          0.10379 * (SFGENH5  - 69.3384676)/ 20.141323+
          0.35362 * (EMOT5    - 74.6684030)/ 18.209059+
          0.19588 * (ROLEE3   - 79.9677043)/ 34.229373+
          0.13950 * (SOCFUN2  - 82.1785891)/ 23.568127+
          0.28769 * (ENFAT4   - 59.5636224)/ 21.334831 ;

label ffm1 = "Physical health factor score";
label ffm2 = "Mental health factor score";


*** 2) Transform composite scores to t-scores *******************;

  FSFM1 = (FFM1 * 10) +50;
  FSFM2 = (FFM2 * 10) +50;

  label fsfm1="Physical health factor T-score";
  label fsfm2="Mental health factor T-score";

run

*****************************************************************;
TITLE1 "SF36 V2";
proc MEANS data=TEMP1;
VAR phyfun10 rolep4 sfpain2 pain2 sfgenh5 genh5 emot5 rolee3 socfun2 enfat4 agg_phys agg_ment
pf_t rp_t bp_t gh_t em_t re_t sf_t en_t AGG_PHYS_T AGG_MENT_T
ffm1 ffm2 fsfm1 fsfm2;
run;
*****************************************************************;

*/

proc datasetS NOLIST;
DELETE temp1 temp2 temp3 temp4;
run; QUIT;

%MEND SF36;



