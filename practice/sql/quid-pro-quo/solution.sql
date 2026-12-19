select distinct a.repo_name,a.reviewer as first_engineer, b.reviewer as second_engineer
from code_reviews a join code_reviews b on a.repo_name= b.repo_name and a.reviewer<b.reviewer order by a.repo_name,a.reviewer,b.reviewer
