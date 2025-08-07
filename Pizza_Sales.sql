

Use Pizza_Sales
Go 

Select *
    From Pizza_Sales ;


	Select SUM(total_price) as Total_Revenue
	   From Pizza_Sales ;


    Select SUM(total_price)/COUNT(Distinct Order_Id) as Avg_Order_Value
        From  Pizza_Sales ;


   Select Sum(quantity) as Total_Pizza_Sold
	     From Pizza_Sales ;


    Select Count(Pizza_id) 
	     From Pizza_Sales ;

   Select Count(Distinct Order_id) as total_orders
	     From Pizza_Sales ;


Select cast (Sum(Quantity) as decimal(10,2)) / cast (Count(Distinct order_id) as decimal(10,2)) as percentage_sales
		From pizza_Sales ;


Select cast(cast (Sum(Quantity) as decimal(10,2)) / cast (Count(Distinct order_id) as decimal(10,2))as decimal(10,2))
					As Avg_Pizza_Per_Order
		From pizza_Sales ;

---------Trend by weekday 

Select DATENAME(DW, order_date) as order_day , Count(Distinct Order_id) as Total_Orders
			From Pizza_Sales 
			Group By DATENAME(DW, order_date) ;


---------Hourly trend 

Select DATEPART(Hour,order_time) As Order_Hours , Count(Distinct Order_id) as Total_Orders
			From Pizza_Sales 
			Group By DATEPART(Hour,order_time)
			Order By  DATEPART(Hour,order_time) ;


Select pizza_category, sum(total_price) as total_revenue , Sum(total_price) *100 / 
			(Select sum(total_price) from pizza_sales) as percentage_sales
			 From Pizza_Sales
			 Group by pizza_category;


Select pizza_category, sum(total_price) as total_revenue , Sum(total_price) *100 / 
			(Select sum(total_price) from pizza_sales) as percentage_sales
			 From Pizza_Sales
			 where MONTH(order_date) = 1 
			 Group by pizza_category;


Select pizza_size, cast(sum(total_price) as decimal(10,2)) as total_revenue , cast(Sum(total_price) *100 / 
			(Select sum(total_price) from pizza_sales)as decimal(10,2)) as PCT
			 From Pizza_Sales
			 Group by pizza_size
			 order by PCT Desc ;


Select pizza_category, sum(total_price) as total_revenue , Sum(total_price) *100 / 
			(Select sum(total_price) from pizza_sales) as percentage_sales
			 From Pizza_Sales
			 where DATEPART(quarter,order_date)= 1
			 Group by pizza_category;


---------------Sales by Pizza Category 


Select pizza_category, sum(quantity) as Total_Pizza_Sold
		From Pizza_Sales
		Group by pizza_category ;


---------------Top 5 bestsellers in respect to pizza name 

Select Top 5 pizza_name , sum(quantity) as total_pizza_sold 
		From Pizza_Sales
		 Group by pizza_name 
		 order by sum(quantity) Desc ;

Select Top 5 pizza_name , sum(quantity) as total_pizza_sold 
		From Pizza_Sales
		 Group by pizza_name 
		 order by sum(quantity) Asc ;



















