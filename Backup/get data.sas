
*********************************************************
* Edinburgh University - ECTU							*
*														*
* HOT2 Final Report 'get data.sas' 					*
* Hannah Ensor 13/04/2021 								*
* This programme imports the data						*
* changes:												*
*********************************************************;

libname rawdata "Z:\ECTU Current Trials\1 CURRENT PROJECTS\HOT2\TMF\9. CRF_STATS_DM\9.2 STATS\Unblinded\Final Report\HME\02_Rawdata";
/*
%macro dataextraction (tablename,savedname);

proc sql;
connect to odbc(dsn=Opportunity uid=hensor password=XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX);
create table rawdata.&savedname as
select * from connection to odbc (select * from &tablename);
disconnect from odbc;
quit;
run;
%mend dataextraction;
*/

%macro dataextraction (tablename);

proc sql;
connect to odbc(dsn=Hot2 uid=hensor );
create table rawdata.&tablename as
select * from connection to odbc (select * from &tablename);
disconnect from odbc;
quit;
run;
%mend dataextraction;

%dataextraction(AuditEvent);
%dataextraction(AdverseEvents);
%dataextraction(AdverseEventsYN);
%dataextraction(BiopsyDetails);
%dataextraction(ChangeOfStatus);
%dataextraction(ClinicalObservations);
%dataextraction(ClinicDetails);
%dataextraction(CoagulationScreenResults);
%dataextraction(ConcomitantMedications);
%dataextraction(ConcomitantMedicationsYN);
%dataextraction(ConMedsYN);
%dataextraction(DialysisDetails);
%dataextraction(Donordetails);
%dataextraction(DrugAdministration);
%dataextraction(EligibilityChecklist);
%dataextraction(EligibilityConfirm);
%dataextraction(HospitalDischarge);
%dataextraction(Immunosuppression);
%dataextraction(InductionTherapy);
%dataextraction(Informedconsent);
%dataextraction(LaboratoryResults);
%dataextraction(MedicalHistory);
%dataextraction(NewParticipantInterim);
%dataextraction(OperativeDetails);
%dataextraction(Page);
%dataextraction(Participant);
%dataextraction(ParticipantIdentifiers);
%dataextraction(ParticipantStatus);
%dataextraction(PostOpEmployment);
%dataextraction(PostTransplantComplications);
%dataextraction(PostTransplantDialysis);
%dataextraction(PregnancyTest);
%dataextraction(ProtocolVisit);
%dataextraction(QueryComment);
%dataextraction(Randomisation);
%dataextraction(RandomisationIssues);
%dataextraction(ReasonForChange);
%dataextraction(RecipientDetails);
%dataextraction(RenalTransplantHistory);
%dataextraction(RetrievalDetails);
%dataextraction(SF36);
%dataextraction(Site);
%dataextraction(SmokingHistory);
%dataextraction(SubjectRandomisationData);
%dataextraction(TissueTyping);
%dataextraction(Unblindings);
%dataextraction(Visit);
%dataextraction(VisitDatasets);

%dataextraction(Visitadmin);




%dataextraction(Ext_Deviations);
%dataextraction(Ext_Violations);
%dataextraction(Ext_SeriousBreach);
