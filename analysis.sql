-- ============================================
-- E-Commerce Data Analysis Project
-- Author: Marian Moawed
-- ============================================
-- ============================================
-- VIEWS
-- ============================================
-- View 1: Transactions with Month
CREATE VIEW transactions_view AS
SELECT
    * ,
    EXTRACT(MONTH FROM TransactionDate) AS month
FROM transactions;
-- View 2: Month over Month Growth
create view month_over_month_growth as
with monthly_revenue as(
	select   month ,
	sum(TotalValue) as revenue
	from transactions_view group by month),
	
with_last_month_revenue as(
	select month, revenue, lag(revenue,1) over(order by month) as prev_revenue
	from monthly_revenue
)
select month ,revenue,
Round(((revenue - prev_revenue)/ prev_revenue) * 100 , 2) as month_over_month_growth_percent
from with_last_month_revenue;
-- ============================================
-- SALES ANALYSIS
-- ============================================
-- Year and Month Overview
select distinct extract(year from TransactionDate) as year,  month
from transactions_view
order by month
;
-- Revenue by Category
select Category, sum(TotalValue) as revenue
	from
	product p 
	join transactions t 
	on p.ProductID = t.ProductID
	
group by Category
order by revenue desc;
-- Average Order Value (AOV)
select round(avg(TotalValue),2) as AOV
from transactions;
-- ============================================
-- PRODUCT ANALYSIS
-- ============================================
-- Top 10 Products by Revenue
select ProductName, sum(TotalValue) as revenue
from transactions t
join product p
on t.ProductID = p.ProductID
group by ProductName
order by revenue desc
limit 10
;
-- Product Rank within Category
with product_revenue as (
select p.ProductName, p.Category, sum(TotalValue) as revenue
from product p join transactions t
on p.ProductID = t.ProductID
group by  Category, ProductName
)
select ProductName, Category, rank() over(partition by Category order by revenue desc) as product_category_rank
from product_revenue
;
-- ============================================
-- CUSTOMER ANALYSIS
-- ============================================
-- Top 10 Customers by Revenue
select CustomerName, sum(TotalValue) as revenue
from transactions t
join customer c
on t.CustomerID = c.CustomerID
group by CustomerName
order by revenue desc
limit 10
;
-- Revenue by Region
select sum(TotalValue) as revenue ,Region
from transactions t
join customer c
on t.CustomerID = c.CustomerID
group by region
order by revenue desc
;
-- Repeat vs One-time Customers
with customer_orders as(
select CustomerID, count(TransactionID) as total_orders
from transactions
group by CustomerID
),
customer_type as(
select CustomerID, total_orders,
case 
	when total_orders = 1 then 'one-time'
	else 'repeat'
end as customer_type
from customer_orders
)
select customer_type, count(CustomerID) as total_customers
from customer_type
group by customer_type;
-- Inactive Customers (Registered but Never Purchased)
select c.CustomerID, c.CustomerName
from customer c
left join transactions s
on c.CustomerID = s.CustomerID
where s.CustomerID is null;
-- ============================================
-- RFM SEGMENTATION
-- ============================================
create view rfm_segmentation as
with rfm_base as(
	select CustomerID,  (SELECT MAX(TransactionDate) FROM transactions)-Max(TransactionDate) as recency,
		count(TransactionID) as frequency,
		sum(TotalValue) as monetary
	from transactions
	group by CustomerID
),
rfm_scores as(
select *,
	ntile(3) over(order by recency asc) as r_score,
	ntile(3) over(order by frequency desc) as f_score,
	ntile(3) over(order by monetary desc) as m_score
from rfm_base
)
select CustomerID, recency, frequency, monetary,
case
	when r_score = 3 and f_score = 3 and m_score = 3 then 'Champion'
	when f_score = 3 and m_score = 3 then 'loyal'
	when r_score = 1 and f_score >= 2 then 'at risk'
	when r_score = 1 and f_score = 1 then 'lost'
	else 'potential'
end as segment
from rfm_scores
order by segment
;