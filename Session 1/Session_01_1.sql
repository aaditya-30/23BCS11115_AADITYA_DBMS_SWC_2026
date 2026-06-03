SELECT s.date, 
COUNT(a.action)*1.0/count(s.action)
FROM
fb_friend_requests AS s
LEFT JOIN
fb_friend_requests AS a
ON
s.user_id_receiver = a.user_id_receiver
AND
s.user_id_sender = a.user_id_sender
AND
a.action = 'accepted'
WHERE
s.action = 'sent'
GROUP BY s.date;