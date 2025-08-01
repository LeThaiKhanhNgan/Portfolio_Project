--Tính tỉ lệ Return (Return Rate) của từng sản phẩm trong năm 2016 và 2017 (sắp xếp theo thứ tự tỉ lệ giảm dần)

--Đếm số lượng sản phẩm return trong cả 2 năm 2016 và 2017
with table1 as (
		select ProductKey, sum(ReturnQuantity) Quantity
		from AdventureWorks_Returns$
		where year(ReturnDate) = 2016
		group by ProductKey
		Union 
		select ProductKey, sum(ReturnQuantity) Quantity
		from AdventureWorks_Returns$
		where year(ReturnDate) = 2017
		group by ProductKey ),

	table2 as(
		select ProductKey, sum(Quantity) TotalReturnQuantity
		from table1
		group by ProductKey),

----Đếm số lượng sản phẩm bán được trong cả 2 năm 2016 và 2017
	table3 as (
		select ProductKey, sum(OrderQuantity) SaleQuantity from AdventureWorks_Sales_2016$
		group by ProductKey
		union 
		select ProductKey, sum(OrderQuantity) SaleQuantity from AdventureWorks_Sales_2017$
		group by ProductKey),

	table4 as (
		select ProductKey, sum(SaleQuantity) TotalSaleQuantity
		from table3
		group by ProductKey
)

--Tính return rate (%) của từng sản phẩm
select P.ProductKey, 
		ProductSKU, 
		ProductName, 
		case when TotalSaleQuantity = 0 then '0%'
		else concat(round((TotalReturnQuantity / TotalSaleQuantity) * 100, 2), '%')  
		end ReturnRate
from table4 inner join table2 
					on table4.ProductKey = table2.ProductKey
			inner join AdventureWorks_Products$ P 
					on table4.ProductKey = P.ProductKey
order by concat(round((TotalReturnQuantity / TotalSaleQuantity) * 100, 2), '%') desc






