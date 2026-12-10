select
  u.username,
  sum(ad.revenue) as total_revenue
from 
  users u 
inner join
  ad_impressions ad
on u.user_id = ad.user_id
group by u.username
having total_revenue is not null
order by total_revenue desc;
