/* cap input rows for the captured run */
options obs=100;
libname ST522 ".";

data ST522.employee_addresses;
  length Employee_Name $ 25;
  input Employee_ID Employee_Name $25.;
  datalines;
1 Lee, Ann
2 Ray, Bob
3 Fox, Cy
;
run;
data ST522.employee_organization;
  length Department $ 25;
  input Employee_ID Department $25.;
  datalines;
1 Engineering
2 Engineering
3 Sales
;
run;
data ST522.employee_phones;
  length Phone_Type $ 8 Phone_Number $ 16;
  input Employee_ID Phone_Type $ Phone_Number $16.;
  datalines;
1 Home +1(555)100-0001
1 Work +1(555)200-0001
2 Home +1(555)100-0002
3 Home +1(555)100-0003
;
run;
