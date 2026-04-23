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
  ---INTERMEDIATE QUESTIONS
  ---QUESTION 11
  SELECT SUM(Sale_Price) AS Total_Revenue
FROM  [pc_data].[dbo].[1772542271737_pc_data];
  ---QUESTION 12
  SELECT SUM(Sale_Price - Cost_Price) AS Total_Profit
FROM  [pc_data].[dbo].[1772542271737_pc_data];
  ---QUESTION 13
SELECT AVG(Discount_Amount) AS Avg_Discount
FROM [pc_data].[dbo].[1772542271737_pc_data];
  ---QUESTION 14
  SELECT SUM(Finance_Amount) AS Total_Finance
FROM  [pc_data].[dbo].[1772542271737_pc_data];
  ---QUESTION 15
  SELECT PC_Make, SUM(Sale_Price) AS Total_Revenue
FROM  [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY PC_Make;
  ---QUESTION 16 
  SELECT Storage_Type, AVG(Sale_Price) AS Avg_Sale_Price
FROM  [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Storage_Type;
  ---QUESTION 17
  SELECT Shop_Name, SUM(Sale_Price) AS Total_Revenue
FROM  [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Shop_Name;
  ---QUESTION 18
  SELECT Sales_Person_Name, SUM(Sale_Price) AS Total_Revenue
FROM  [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Sales_Person_Name;
  ---QUESTION 19
  SELECT Payment_Method, AVG(Credit_Score) AS Avg_Credit_Score
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Payment_Method;
  ---QUESTION 20
  SELECT Sales_Person_Department, SUM(Cost_of_Repairs) AS Total_Repairs_Cost
FROM [pc_data].[dbo].[1772542271737_pc_data]
GROUP BY Sales_Person_Department;
