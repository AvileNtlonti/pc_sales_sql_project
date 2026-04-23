SELECT TOP (1000) [Continent]
      ,[Country_or_State]
      ,[Province_or_City]
      ,[Shop_Name]
      ,[Shop_Age]
      ,[PC_Make]
      ,[PC_Model]
      ,[Storage_Type]
      ,[Customer_Name]
      ,[Customer_Surname]
      ,[Customer_Contact_Number]
      ,[Customer_Email_Address]
      ,[Sales_Person_Name]
      ,[Sales_Person_Department]
      ,[Cost_Price]
      ,[Sale_Price]
      ,[Payment_Method]
      ,[Discount_Amount]
      ,[Purchase_Date]
      ,[Ship_Date]
      ,[Finance_Amount]
      ,[RAM]
      ,[Credit_Score]
      ,[Channel]
      ,[Priority]
      ,[Cost_of_Repairs]
      ,[Total_Sales_per_Employee]
      ,[PC_Market_Price]
      ,[Storage_Capacity]
  FROM [pc_data].[dbo].[1772542271737_pc_data]
---Advanced questions
--QUESTION 21
SELECT Shop_Name,
       SUM(TRY_CAST(Sale_Price AS DECIMAL(10,2)) 
         - TRY_CAST(Cost_Price AS DECIMAL(10,2))) AS Total_Profit
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Shop_Name;
--QUESTION 22
SELECT *,
       SUM(CAST(Sale_Price AS BIGINT) 
       -CAST(Cost_Price AS BIGINT) 
       /(CAST(Sale_Price AS BIGINT) ) AS Profit_Margin
FROM [pc_data].[dbo].[1772542271737_pc_data];
--QUESTION 23
SELECT TOP 1 Continent,
       SUM(TRY_CAST(Sale_Price AS DECIMAL(10,2))) AS Total_Revenue
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Continent
ORDER BY Total_Revenue DESC;

--QUESTION 24
SELECT RAM,
       AVG(TRY_CAST(Sale_Price AS DECIMAL(10,2))) AS Avg_Sale_Price
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY RAM;
--QUESTION 25
SELECT TOP 1 PC_Model,
       TRY_CAST(Sale_Price AS DECIMAL(10,2)) AS Sale_Price
FROM [pc_data].[dbo].[1772542271737_pc_data]
ORDER BY TRY_CAST(Sale_Price AS DECIMAL(10,2)) DESC;
--QUESTION 26
SELECT AVG(DATEDIFF(DAY,TRY_CONVERT(DATE, Purchase_Date),TRY_CONVERT(DATE, Ship_Date))) AS Avg_Days
FROM [pc_data].[dbo].[1772542271737_pc_data];
--QUESTION 27
SELECT TOP 1 Sales_Person_Department,
       SUM(TRY_CAST(Sale_Price AS DECIMAL(10,2))) AS Total_Revenue
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Sales_Person_Department
ORDER BY Total_Revenue DESC;
--QUESTION 28
SELECT Storage_Capacity,
       SUM(TRY_CAST(Sale_Price AS DECIMAL(10,2))) AS Total_Revenue
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Storage_Capacity;
--QUESTION 29
SELECT *
FROM [pc_data].[dbo].[1772542271737_pc_data]
WHERE TRY_CAST(Sale_Price AS DECIMAL(10,2)) 
    < TRY_CAST(PC_Market_Price AS DECIMAL(10,2));
--QUESTION 30
SELECT Sales_Person_Name,
       SUM(TRY_CAST(Sale_Price AS DECIMAL(10,2))) AS Total_Sales,
       RANK() OVER (ORDER BY 
           SUM(TRY_CAST(Sale_Price AS DECIMAL(10,2))) DESC) AS Sales_Rank
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Sales_Person_Name;