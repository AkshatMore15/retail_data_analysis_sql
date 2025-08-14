CREATE DATABASE RETAIL_DATA_ANALYSIS;

USE RETAIL_DATA_ANALYSIS;


SELECT*FROM Customer;

SELECT*FROM TRANSACTIONS;

SELECT*FROM PROD_CAT_INFO;



--- Q1 BEGIN-----------------------------------------------------------------------------------

SELECT 'CUSTOMER' AS TABLE_NAME, COUNT(*) AS TOTAL_RECORD FROM Customer
UNION ALL
SELECT 'PROD_CAT_INFO' AS TABLE_NAME, COUNT(*) AS TOTAL_RECORD FROM PROD_CAT_INFO
UNION ALL
SELECT 'TRANSACTIONS' AS TABLE_NAME, COUNT(*) AS TOTAL_RECORD FROM TRANSACTIONS
UNION ALL
SELECT 'GRAND TOTAL' AS TABLE_NAME, SUM(TOTAL_RECORD) 
FROM (
    SELECT COUNT(*) AS TOTAL_RECORD FROM Customer
    UNION ALL
    SELECT COUNT(*) FROM PROD_CAT_INFO
    UNION ALL
    SELECT COUNT(*) FROM TRANSACTIONS
) AS T1;

--- Q1 END-------------------------------------------------------------------------------------


SELECT 'RETURN' AS TRANSACTION_TYPE, 
       COUNT(QTY) AS TOTAL_RETURN_TRANSACTION
FROM (
    SELECT QTY
    FROM TRANSACTIONS
    WHERE QTY < 0
) AS T1;


SELECT *,
       STR_TO_DATE(DOB, '%d/%m/%Y') AS NEW_FORMAT_DOB
FROM Customer;

SELECT *,
       STR_TO_DATE(tran_date, '%d/%m/%Y') AS NEW_FORMAT_TRAN_DATE
FROM TRANSACTIONS;


SELECT 
    MIN(STR_TO_DATE(tran_date, '%d/%m/%Y')) AS BEGIN_TRANSACTION_DATE,
    MAX(STR_TO_DATE(tran_date, '%d/%m/%Y')) AS END_TRANSACTION_DATE,
    DATEDIFF(
        MAX(STR_TO_DATE(tran_date, '%d/%m/%Y')), 
        MIN(STR_TO_DATE(tran_date, '%d/%m/%Y'))
    ) AS NUMBER_OF_DAYS,
    TIMESTAMPDIFF(MONTH, 
        MIN(STR_TO_DATE(tran_date, '%d/%m/%Y')), 
        MAX(STR_TO_DATE(tran_date, '%d/%m/%Y'))
    ) AS NUMBER_OF_MONTHS,
    TIMESTAMPDIFF(YEAR, 
        MIN(STR_TO_DATE(tran_date, '%d/%m/%Y')), 
        MAX(STR_TO_DATE(tran_date, '%d/%m/%Y'))
    ) AS NUMBER_OF_YEARS
FROM TRANSACTIONS;




SELECT PROD_CAT FROM 
PROD_CAT_INFO
WHERE PROD_SUBCAT = 'DIY';






SELECT STORE_TYPE AS CHANNELS, COUNT(STORE_TYPE) AS TOTAL_TRANSACTIONS
FROM TRANSACTIONS
GROUP BY STORE_TYPE
ORDER BY TOTAL_TRANSACTIONS DESC
LIMIT 1;


SELECT 'MALE' AS GENDER, COUNT(GENDER) AS TOTAL_COUNT
FROM Customer
WHERE Gender='M'
UNION ALL 
SELECT 'FEMALE' AS GENDER, COUNT(GENDER) AS TOTAL_COUNT
FROM Customer
WHERE Gender='F';



SELECT city_code, COUNT(city_code) AS MAX_CUSTOMER
FROM Customer
GROUP BY city_code
ORDER BY MAX_CUSTOMER DESC
LIMIT 1;



SELECT 'BOOKS' AS CATEGORY, COUNT(PROD_SUBCAT) AS COUNT_OF_SUB_CAT_OF_BOOK
FROM 
PROD_CAT_INFO
WHERE PROD_CAT LIKE 'BOO%';


 
SELECT 
    TA.prod_cat_code AS PRODUCT_CATEGORY_CODE, 
    prod_cat AS PRODUCT_CATEGORY, 
    COUNT(Qty) AS MAX_QUANTITY
FROM TRANSACTIONS AS TA 
LEFT JOIN PROD_CAT_INFO AS PCI 
    ON TA.prod_cat_code=PCI.prod_cat_code 
   AND TA.prod_subcat_code=PCI.prod_sub_cat_code
GROUP BY TA.prod_cat_code, prod_cat
ORDER BY MAX_QUANTITY DESC
LIMIT 1;



SELECT PCI.prod_cat AS PRODUCT_CATEGORY, SUM(CAST(TOTAL_AMT AS FLOAT)) AS TOTAL_REVENUE FROM 
TRANSACTIONS AS TR
INNER JOIN prod_cat_info AS PCI
ON TR.prod_cat_code=PCI.prod_cat_code AND TR.prod_subcat_code=PCI.prod_sub_cat_code
WHERE PCI.prod_cat = 'BOOKS' OR PCI.prod_cat= 'ELECTRONICS' 
GROUP BY PCI.prod_cat;



SELECT CUST_ID AS CUSTOMER_ID, COUNT(total_amt) AS TOTAL_NUMBER_OF_TRANSACTIONS
FROM
Transactions
WHERE QTY>0
GROUP BY CUST_ID
HAVING COUNT(total_amt)>10;



SELECT 
prod_cat AS PRODUCT_CATEGORY, SUM(CAST(TOTAL_AMT AS FLOAT)) AS TOTAL_AMT
FROM
Transactions AS TR
LEFT JOIN prod_cat_info AS PCI
ON TR.prod_cat_code=PCI.prod_cat_code AND TR.prod_subcat_code=PCI.prod_sub_cat_code
WHERE Store_type = 'FLAGSHIP STORE' AND PROD_CAT IN ('CLOTHING', 'ELECTRONICS')
GROUP BY prod_cat
UNION ALL
SELECT 'GRAND TOTAL', SUM (TOTAL_AMT) FROM (SELECT 
prod_cat, SUM(CAST(TOTAL_AMT AS FLOAT)) AS TOTAL_AMT
FROM
Transactions AS TR
LEFT JOIN prod_cat_info AS PCI
ON TR.prod_cat_code=PCI.prod_cat_code AND TR.prod_subcat_code=PCI.prod_sub_cat_code
WHERE Store_type = 'FLAGSHIP STORE' AND PROD_CAT IN ('CLOTHING', 'ELECTRONICS')
GROUP BY prod_cat) AS T1 ;



SELECT GENDER, PROD_CAT, PROD_SUBCAT,SUM(CAST(TOTAL_AMT AS FLOAT)) 
AS TOTAL_REVENUE FROM Customer AS C
LEFT JOIN Transactions AS TR
ON C.customer_Id=TR.cust_id 
INNER JOIN prod_cat_info AS PCI 
ON TR.prod_cat_code=PCI.prod_cat_code AND TR.prod_subcat_code=PCI.prod_sub_cat_code
WHERE GENDER = 'M' AND PROD_CAT='ELECTRONICS' 
GROUP BY GENDER, PROD_CAT, PROD_SUBCAT;



SELECT 
    prod_subcat AS PRODUCT_SUB_CATEGORY, 
    SUM(TOTAL_AMT) AS TOTAL_SALES,

    -- % contribution to total sales
    SUM(TOTAL_AMT) / (SELECT SUM(TOTAL_AMT) FROM Transactions) AS TOTAL_SALES_PERCENTAGE,

    -- % contribution to total returns
    SUM(CASE WHEN QTY < 0 THEN QTY ELSE 0 END) 
        / (SELECT SUM(QTY) FROM Transactions WHERE QTY < 0) AS TOTAL_RETURNS_PERCENTAGE

FROM Transactions AS TR
LEFT JOIN prod_cat_info AS PCI
       ON TR.prod_cat_code = PCI.prod_cat_code 
      AND TR.prod_subcat_code = PCI.prod_sub_cat_code
GROUP BY prod_subcat
ORDER BY TOTAL_SALES DESC
LIMIT 5;




SELECT 
    C.customer_id AS CUSTOMER_ID,
    TIMESTAMPDIFF(YEAR, STR_TO_DATE(C.DOB, '%e/%c/%Y'), CURDATE()) AS CUST_AGE,
    STR_TO_DATE(TR.tran_date, '%e/%c/%Y') AS TRANSACTION_DATE,
    SUM(CAST(TR.total_amt AS DECIMAL(18,2))) AS TOTAL_SALES
FROM Customer AS C
LEFT JOIN Transactions AS TR
  ON C.customer_id = TR.cust_id
WHERE TIMESTAMPDIFF(YEAR, STR_TO_DATE(C.DOB, '%e/%c/%Y'), CURDATE()) BETWEEN 25 AND 35
  AND STR_TO_DATE(TR.tran_date, '%e/%c/%Y')
      BETWEEN STR_TO_DATE('1/11/2013','%e/%c/%Y')
          AND STR_TO_DATE('30/11/2013','%e/%c/%Y')
GROUP BY 
    C.customer_id,
    TIMESTAMPDIFF(YEAR, STR_TO_DATE(C.DOB, '%e/%c/%Y'), CURDATE()),
    STR_TO_DATE(TR.tran_date, '%e/%c/%Y');




SELECT 
    PCI.prod_cat AS PRODUCT_CATEGORY, 
    SUM(CAST(TR.total_amt AS DECIMAL(18,2))) AS TOTAL_VALUE_OF_RETURN
FROM Transactions AS TR
INNER JOIN prod_cat_info AS PCI
    ON TR.prod_cat_code = PCI.prod_cat_code 
   AND TR.prod_subcat_code = PCI.prod_sub_cat_code
WHERE TR.qty < 0
  AND STR_TO_DATE(TR.tran_date, '%e/%c/%Y')
      BETWEEN STR_TO_DATE('1/09/2013', '%e/%c/%Y')
          AND STR_TO_DATE('30/11/2013', '%e/%c/%Y')
GROUP BY PCI.prod_cat
ORDER BY TOTAL_VALUE_OF_RETURN ASC   -- lowest (most negative) = max returns
LIMIT 1;



SELECT 
    TR.store_type, 
    SUM(CAST(TR.total_amt AS DECIMAL(18,2))) AS TOTAL_SALE_AMT,
    COUNT(PCI.prod_cat) AS QUANTITY_OF_SALE
FROM Transactions AS TR
INNER JOIN prod_cat_info AS PCI
    ON TR.prod_cat_code = PCI.prod_cat_code 
   AND TR.prod_subcat_code = PCI.prod_sub_cat_code
GROUP BY TR.store_type
ORDER BY TOTAL_SALE_AMT DESC, QUANTITY_OF_SALE DESC
LIMIT 1;





SELECT 
prod_cat AS PRODUCT_CATEGORY, AVG(CAST(TOTAL_AMT AS FLOAT)) AS SALES_MORE_THAN_AVG
FROM
Transactions AS TR
INNER JOIN prod_cat_info AS PCI
ON TR.prod_cat_code=PCI.prod_cat_code AND TR.prod_subcat_code=PCI.prod_sub_cat_code
GROUP BY prod_cat
HAVING AVG(CAST(TOTAL_AMT AS FLOAT)) > 
(SELECT AVG(CAST(TOTAL_AMT AS FLOAT)) FROM Transactions);




SELECT *
FROM (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY COUNT(PCI.prod_cat) DESC) AS RNUM,
        PCI.prod_cat,
        PCI.prod_subcat,
        AVG(CAST(TR.total_amt AS DECIMAL(18,2))) AS AVG_SALE,
        SUM(CAST(TR.total_amt AS DECIMAL(18,2))) AS TOTAL_SALE,
        COUNT(PCI.prod_cat) AS TOTAL_QUANTITY
    FROM Transactions AS TR
    INNER JOIN prod_cat_info AS PCI
        ON TR.prod_cat_code = PCI.prod_cat_code
       AND TR.prod_subcat_code = PCI.prod_sub_cat_code
    GROUP BY PCI.prod_cat, PCI.prod_subcat
) AS T1
WHERE RNUM BETWEEN 1 AND 5;
