/* cap input rows for the captured run */
options obs=100;
libname ST522 ".";

data ST522.order_fact;
  input Customer_ID Order_Type Total_Retail_Price;
  datalines;
1 1 100
1 1 200
2 1 50
2 1 60
3 1 400
3 2 10
4 1 80
5 3 500
;
run;
