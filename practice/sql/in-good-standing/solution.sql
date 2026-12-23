select count(distinct user_id) as active_users_with_transactions 
from(
select u.user_id from users u inner join transactions t
on u.user_id = t.user_id where u.account_status='active' and t.transaction_date like '2026-04%'
)
