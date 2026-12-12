/* cap input rows for the captured run */
options obs=100;
libname ST522 ".";

data ST522.sales;
  length First_Name Last_Name Country $ 12;
  input Employee_ID First_Name $ Last_Name $ Country $;
  datalines;
1 Ann Lee AU
2 Bob Ray AU
3 Cy Fox US
4 Di Moe US
;
run;
data ST522.order_fact;
  input Employee_ID Order_ID Order_Date date9. Total_Retail_Price;
  format Order_Date date9.;
  datalines;
1 101 05JAN2011 150
1 102 06FEB2011 120
2 103 07MAR2011 90
2 104 08MAR2011 60
3 105 09APR2011 500
3 106 10MAY2011 40
4 107 11JUN2011 20
4 108 12JUN2010 900
;
run;
