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
  
 --- BATCH 1 BASIC QUESTIONS
--- QUESTION 1
SELECT COUNT(*) AS TotalSales
FROM [pc_data].[dbo].[1772542271737_pc_data];
--- QUESTION 2
SELECT Continent, COUNT(*) AS TotalSales
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Continent;
--- QUESTION 3
SELECT Country_or_State, COUNT(*) AS TotalSales
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Country_or_State;
--- QUESTION 4 
SELECT DISTINCT Shop_Name
FROM [pc_data].[dbo].[1772542271737_pc_data];
--- QUESTION 5 
SELECT AVG(Sale_Price) AS AvgSalePrice
FROM [pc_data].[dbo].[1772542271737_pc_data];
--- QUESTION 6
SELECT 
    MAX(Sale_Price) AS HighestPrice,
    MIN(Sale_Price) AS LowestPrice
FROM [pc_data].[dbo].[1772542271737_pc_data];
--- QUESTION 7
SELECT Payment_Method, COUNT(*) AS TotalSales
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Payment_Method;
--- QUESTION 8
SELECT Channel, COUNT(*) AS TotalSales
FROM  [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Channel;
--- QUESTION 9
SELECT Priority, COUNT(*) AS TotalSales
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Priority;
--- QUESTION 10
select count (distinct(PC_make))
FROM [pc_data].[dbo].[1772542271737_pc_data]