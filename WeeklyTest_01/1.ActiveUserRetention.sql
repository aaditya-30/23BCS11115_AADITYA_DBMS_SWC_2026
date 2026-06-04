-- SELECT * FROM user_actions;
SELECT 7 as month, COUNT(DISTINCT ua.event_type) as monthly_active_users
from user_actions ua
where
((ua.event_date >= '07/01/2022' AND ua.event_date<='07/31/2022') AND
ua.event_type = 'sign-in' OR 
ua.event_type = 'like'OR 
ua.event_type = 'comment')
AND
((ua.event_date >= '06/01/2022' AND ua.event_date<='06/30/2022') AND 
ua.event_type = 'sign-in' OR 
ua.event_type = 'like'OR 
ua.event_type = 'comment');