select ci.content_type, avg(cv.watch_seconds)
from content_items ci 
inner join content_views cv 
on ci.content_id=cv.content_id 
group by ci.content_type;
