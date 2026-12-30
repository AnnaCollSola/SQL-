/*

Tables:

DimCustomer:
customerid |  category  |    country    |       industry       
------------+------------+---------------+----------------------
          1 | Individual | Indonesia     | Engineering
        614 | Individual | United States | Product Management
        615 | Individual | China         | Services
        616 | Individual | Russia        | Accounting
        617 | Individual | Chile         | Business Development
        ...

DimMonth:
 monthid | year | month | monthname | quarter | quartername 
---------+------+-------+-----------+---------+-------------
   20091 | 2009 |     1 | Janauary  |       1 | Q1
  200910 | 2009 |    10 | October   |       4 | Q4
  200911 | 2009 |    11 | November  |       4 | Q4
  200912 | 2009 |    12 | December  |       4 | Q4
   20092 | 2009 |     2 | February  |       1 | Q1
  ...

FactBilling:
 billid | customerid | monthid | billedamount 
--------+------------+---------+--------------
      1 |          1 |   20091 |         5060
      2 |        614 |   20091 |         9638
      3 |        615 |   20091 |        11573
      4 |        616 |   20091 |        18697
      5 |        617 |   20091 |          944
...

*/


-- Calculate the total billed amount by year and customer category, including separate subtotals by year and by customer category.

SELECT
    year,
    category,
    SUM(billedamount) AS totalbilledamount

FROM "FactBilling"

LEFT JOIN "DimCustomer"
ON "FactBilling".customerid = "DimCustomer".customerid

LEFT JOIN "DimMonth"
    ON "FactBilling".monthid = "DimMonth".monthid

GROUP BY GROUPING SETS (
    (year),
    (category),
    (year, category)
);

/*
Output:

year |  category  | totalbilledamount 
------+------------+-------------------
 2012 | Individual |          61780207
 2015 | Individual |          60947992
 2009 | Company    |          59048255
 2011 | Individual |          60867794
 2017 | Company    |          58408457
 2015 | Company    |          58860727
 2019 | Company    |          59436758
 2017 | Individual |          61118197
 2013 | Individual |          61408647
 2018 | Individual |          60966520
 2014 | Individual |          60864221
 2010 | Individual |          60758919
 2019 | Individual |          61383737
 2009 | Individual |          61215072
 2016 | Company    |          58969379
 2012 | Company    |          58981336
 2010 | Company    |          58725739
 2014 | Company    |          58375062
 2016 | Individual |          61463910
 2018 | Company    |          58629460
 2013 | Company    |          59450681
 2011 | Company    |          58559675
 2015 |            |         119808719
 2011 |            |         119427469
 2014 |            |         119239283
 2010 |            |         119484658
 2017 |            |         119526654
 2019 |            |         120820495
 2016 |            |         120433289
 2012 |            |         120761543
 2018 |            |         119595980
 2009 |            |         120263327
 2013 |            |         120859328
      | Company    |         647445529
      | Individual |         672775216

*/


