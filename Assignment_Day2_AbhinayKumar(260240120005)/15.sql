SELECT *
FROM asia
WHERE
(country='India' AND YEAR(dot)=2018 AND amount>15000)
OR
(country='China' AND YEAR(dot)=2018 AND amount<20000)
OR
(country='Singapore' AND YEAR(dot)=2018 AND amount>40000);