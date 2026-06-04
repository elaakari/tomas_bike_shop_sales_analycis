with CTE as(
select * from bike_share_yr_0
union all
select * from bike_share_yr_1)
/*select * from CTE A*/

select 
dteday,
season,
A.yr,
weekday,
hr,
rider_type,
price,
riders,
COGS,
CONVERT(float, riders) *CONVERT(float, price) as revennue,
CONVERT(float, riders)  *CONVERT(float, price)  - CONVERT(float,COGS) as profit
from CTE A
LEFT JOIN cost_table B
on A.yr=B.yr