CREATE TABLE retail_store_sales(
Transaction_ID	BIGINT PRIMARY KEY,
Date TIMESTAMP,	
Customer_Name VARCHAR(100),
Product	TEXT,
Total_Items	INT,
Total_Cost NUMERIC(10,2),
Payment_Method VARCHAR(50),	
City VARCHAR(50),	
Store_Type	VARCHAR(50),
Discount_Applied BOOLEAN,	
Customer_Category VARCHAR(20),
Season	VARCHAR(20),
Promotion VARCHAR(100)
);
SELECT * FROM retail_store_sales LIMIT 10;

-----DATA CLEANING -----------

UPDATE retail_store_sales
SET customer_Name = TRIM(customer_Name),
    City = TRIM(City),
    Store_type = TRIM(Store_type),
    Customer_category = TRIM(Customer_category),
    Season = TRIM(Season),
    Promotion = TRIM(Promotion),
    Payment_method = TRIM(Payment_method),
    Product = TRIM(Product);

DELETE FROM retail_store_sales a
USING retail_store_sales b
WHERE a.ctid < b.ctid
  AND a.transaction_id = b.transaction_id
  AND a.date = b.date
  AND a.customer_name = b.customer_name
  AND a.product = b.product
  AND a.total_items = b.total_items
  AND a.total_cost = b.total_cost
  AND a.payment_method = b.payment_method
  AND a.city = b.city
  AND a.store_type = b.store_type
  AND a.discount_applied = b.discount_applied
  AND a.customer_category = b.customer_category
  AND a.season = b.season
  AND a.promotion = b.promotion;

-------How many total transactions are there?-----------

SELECT COUNT(*) AS total_transaction
FROM retail_store_sales;

SELECT COUNT(DISTINCT transaction_id) AS total_transaction
FROM retail_store_sales;

----------------How many unique customers are in the dataset?-------
 SELECT COUNT(DISTINCT customer_name ) AS unique_customers
FROM retail_store_sales; 

--------What are the top 5 most common products sold across all transactions?---------

SELECT 
    TRIM(UNNEST(string_to_array(product, ','))) AS product_name,
    COUNT(*) AS times_sold
FROM retail_store_sales
GROUP BY product_name
ORDER BY times_sold DESC
LIMIT 5;

----------Which cities have the highest number of transactions?----------------
SELECT city,
      COUNT(*) AS total_trasanction 
FROM retail_store_sales
GROUP BY city
ORDER BY total_trasanction DESC;

-----Which customer categories spend the most on average?--------
SELECT Customer_Category,
   ROUND(AVG(Total_Cost) ,2) avg_spending 
FROM retail_store_sales
GROUP BY Customer_Category
ORDER BY avg_spending DESC;

------Do certain customer categories prefer specific payment methods?-----

SELECT Customer_Category,
             Payment_Method,
  COUNT(*) AS total_transactions
FROM retail_store_sales
GROUP BY Customer_Category,Payment_Method
ORDER BY Customer_Category,total_transactions DESC;

-----What is the average number of items bought per transaction per store type?---

SELECT Store_Type,
   ROUND(AVG(Total_Items),2)avg_items_per_transaction
FROM retail_store_sales
GROUP BY Store_Type
ORDER BY avg_items_per_transaction DESC;

----What is the average cost of transactions where a discount was applied vs not applied?-----

SELECT Discount_Applied,
    ROUND(AVG(Total_Cost),2) avg_transaction_cost
FROM  retail_store_sales
GROUP BY Discount_Applied;

------Compare the average number of items purchased for different promotion types.--------

SELECT 
    Promotion,
 ROUND(AVG(Total_Items),2) avg_items_purchased
 FROM  retail_store_sales
 GROUP BY Promotion
 ORDER BY avg_items_purchased DESC;

------Which promotion type seems to be most effective in terms of increasing total cost?-----

SELECT  Promotion,
  COUNT(*) AS total_transactions,
  SUM (Total_Items) AS total_items_sold,
  ROUND(AVG(Total_Items),2) avg_items_per_transactions
  FROM retail_store_sales
  GROUP BY Promotion
  ORDER BY avg_items_per_transactions DESC;

----Which season has the highest total revenue?----

SELECT Season,
  ROUND(SUM(Total_Cost),2)Total_REVENUE
  FROM retail_store_sales
  GROUP BY Season 
  ORDER BY Total_REVENUE DESC;

-------Are there seasonal preferences for certain store types or product categories?---------

--BY STORE TYPE

   SELECT Season,Store_Type,
 ROUND(SUM(Total_Cost),2)Total_REVENUE
 FROM retail_store_sales
 GROUP BY Season,Store_Type
 ORDER BY Season,Total_REVENUE DESC;
 
-----BY PRODUCT CATEGORIES 
SELECT Season,Product,
ROUND(SUM(Total_Cost),2)Total_REVENUE
 FROM retail_store_sales
 GROUP BY Season,Product
 ORDER BY Season,Total_REVENUE DESC;


     




   
    


  

   



