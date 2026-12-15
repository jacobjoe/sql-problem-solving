/*

You are given a table of product launches by company by year. Write a query to count the net difference between the number of products companies launched in 2020 with the number of products companies launched in the previous year. Output the name of the companies and a net difference of net products released for 2020 compared to the previous year.

𝐒𝐜𝐡𝐞𝐦𝐚 𝐚𝐧𝐝 𝐃𝐚𝐭𝐚𝐬𝐞𝐭:
CREATE TABLE car_launches(year int, company_name varchar(15), product_name varchar(30));

INSERT INTO car_launches VALUES(2019,'Toyota','Avalon'),(2019,'Toyota','Camry'),(2020,'Toyota','Corolla'),(2019,'Honda','Accord'),(2019,'Honda','Passport'),(2019,'Honda','CR-V'),(2020,'Honda','Pilot'),(2019,'Honda','Civic'),(2020,'Chevrolet','Trailblazer'),(2020,'Chevrolet','Trax'),(2019,'Chevrolet','Traverse'),(2020,'Chevrolet','Blazer'),(2019,'Ford','Figo'),(2020,'Ford','Aspire'),(2019,'Ford','Endeavour'),(2020,'Jeep','Wrangler')

*/

WITH extracted AS (
SELECT
	company_name,
	SUM(CASE WHEN year = 2019 THEN 1 ELSE 0 END) AS nineteen_products,
	SUM(CASE WHEN year = 2020 THEN 1 ELSE 0 END) AS twenty_products
FROM car_launches
WHERE year IN (2019, 2020)
GROUP BY company_name
)
SELECT
	company_name,
	(twenty_products - nineteen_products) AS net_difference
FROM extracted
ORDER BY net_difference DESC;
