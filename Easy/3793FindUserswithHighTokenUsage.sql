/* Write your T-SQL query statement below */
select user_id,
       count(prompt) as prompt_count,
       Round(Cast(sum(tokens) as decimal(10,2)) / count(user_id),2) as avg_tokens
from prompts
group by user_id
having count(prompt) >= 3 and max(tokens) > avg(tokens)
order by avg_tokens desc, user_id