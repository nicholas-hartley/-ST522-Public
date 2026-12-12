/* cap input rows for the captured run */
options obs=100;
libname ST522 ".";

data ST522.staff;
  length Job_Title $ 30;
  infile datalines dlm='|';
  input Employee_ID Job_Title $ Birth_Date : date9.;
  format Birth_Date date9.;
  datalines;
1|Purchasing Agent I|01JAN1950
2|Purchasing Agent I|15MAR1975
3|Purchasing Agent II|20JUN1960
4|Purchasing Agent II|05SEP1985
5|Purchasing Agent III|10OCT1970
6|Purchasing Agent III|12DEC1980
;
run;
