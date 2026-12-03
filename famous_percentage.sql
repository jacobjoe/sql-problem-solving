
/*

Question

A table named “famous” has two columns called user id and follower id. It represents each user ID has a particular follower ID. These follower IDs are also users of #Facebook / #Meta. Then, find the famous percentage of each user. 
Famous Percentage = number of followers a user has / total number of users on the platform.

𝐒𝐜𝐡𝐞𝐦𝐚 𝐚𝐧𝐝 𝐃𝐚𝐭𝐚𝐬𝐞𝐭:
CREATE TABLE famous (user_id INT, follower_id INT);

INSERT INTO famous VALUES
(1, 2), (1, 3), (2, 4), (5, 1), (5, 3), 
(11, 7), (12, 8), (13, 5), (13, 10), 
(14, 12), (14, 3), (15, 14), (15, 13);

*/

WITH distinct_users AS (
SELECT user_id FROM famous UNION SELECT follower_id FROM famous
)
SELECT
	dt.user_id,
	CAST(COUNT(f.follower_id) AS FLOAT) / CAST((SELECT COUNT(*) FROM distinct_users) AS FLOAT) * 100 AS famous_percentage
FROM distinct_users dt 
LEFT JOIN famous f ON dt.user_id = f.user_id
GROUP BY dt.user_id;
