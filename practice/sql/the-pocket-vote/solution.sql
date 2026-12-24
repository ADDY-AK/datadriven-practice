select
  d.os_name, count(d.device_type) as session_count
from 
  devices d
inner join
  user_sessions s
on
  d.device_id=s.device_id
where 
  device_type = 'mobile'
group by os_name;
