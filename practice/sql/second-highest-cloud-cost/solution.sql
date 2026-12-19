select distinct amount from (select amount, dense_rank() over (order by amount desc) as ranking from cloud_costs where amount is not null) where ranking = 2;
