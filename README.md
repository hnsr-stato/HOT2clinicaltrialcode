
'report code.sas' runs the code and calls all the programs that have to run.

'formats.sas' runs the formats and saves them into '04_formats'
'getdata.sas' downloads the data into sas from excel after you have done the above into '02_rawdata'
'macro.sas' sets up how to construct the tables

files in 'Data sort' folder sort the data into flat files these datasets will be saved into the folder '03_derived' 

'Consort and baseline' and 'Primary and secondary analysis' folders contain the code for the tables of the report

if the file says 'code' it is the manipulation of the code into the tables these are saved in '05 results' then the programmes that have 'tables' in their name calls these tables and outputs them into the pdf.

Once this process is done the overall 'report code.sas' program outputs the PDF to '06 report'
I manually save the log file in the sas programme once this has run.




