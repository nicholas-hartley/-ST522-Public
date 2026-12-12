/* cap input rows for the captured run */
options obs=100;
libname ST522 ".";

data ST522.sales;
  length First_Name Last_Name Job_Title $ 25;
  infile datalines dlm='|';
  input Employee_ID First_Name $ Last_Name $ Job_Title $ Salary;
  datalines;
1|Ann|Lee|Sales Rep. I|30000
2|Bob|Ray|Sales Rep. II|35000
3|Cy|Fox|Sales Rep. III|40000
;
run;
data ST522.order_fact;
  input Employee_ID Total_Retail_Price;
  datalines;
1 100
1 200
2 300
3 1000
;
run;
