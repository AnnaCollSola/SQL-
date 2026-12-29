/*
Tables used:

orderdetails:
  |Column|Type|
  |---|---|
  | orderdetailid| bigint|
  | orderid| bigint|
  | productid| bigint|
  | quantity| bigint|
  | unitprice| double precision|
  | currencyid| bigint|

orders:
  |Column|Type|
  |---|---|
  | orderid| bigint|
  | customerid| bigint|
  | ordertimestamp| timestamp with time zone|
  | totalamount| double precision|
  | status| text|

Expected output:
  |Column|
  |---|
  |productid|
  |orderid|
  |ordertimestamp|
  |runningtotal|

Calculate each sales row's revenue as quantity * unitprice, then calculate the running total by product in ordertimestamp, orderid, and orderdetailid order. Display the results in productid order using that same sequence.

*/

