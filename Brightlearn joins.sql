-- Databricks notebook source
SELECT *
FROM brightlearnsql.joins.table_1_users

SELECT *
FROM brightlearnsql.joins.table_2_plans

SELECT *
FROM brightlearnsql.joins.table_3_subscriptions

SELECT *
FROM brightlearnsql.joins.table_4_shows

SELECT *
FROM brightlearnsql.joins.table_5_viewing_sessions


-- Part A (INNER JOIN)--
--Question 1--

SELECT A.user_id,A.user_name,B.subscription_id,B.start_date
FROM brightlearnsql.joins.table_1_users AS A
INNER JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.user_id = B.user_id;

--Question 2--

SELECT A.subscription_id,A.user_id,B.plan_name,B.monthly_price
FROM brightlearnsql.joins.table_3_subscriptions AS A
INNER JOIN brightlearnsql.joins.table_2_plans AS B
ON A.plan_id = B.plan_id;

--Question 3--

SELECT A.session_id,A.user_id,B.show_title,B.genre,A.watch_minutes
FROM brightlearnsql.joins.table_5_viewing_sessions AS A
INNER JOIN brightlearnsql.joins.table_4_shows AS B
ON A.show_id = B.show_id;

--Question 4--
SELECT A.user_id,A.country,B.session_id,B.show_id,B.watch_minutes
FROM brightlearnsql.joins.table_1_users AS A
INNER JOIN brightlearnsql.joins.table_5_viewing_sessions AS B
ON A.user_id = B.user_id;

--Question 5
SELECT A.user_name,A.country,C.plan_name,C.monthly_price,B.start_date
FROM brightlearnsql.joins.table_1_users AS A
INNER JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.user_id = B.user_id
INNER JOIN brightlearnsql.joins.table_2_plans AS C
ON B.plan_id = C.plan_id;

--PART B(LEFT JOIN)--
--Question 6
SELECT A.user_id,A.user_name,B.subscription_id,B.start_date
FROM brightlearnsql.joins.table_1_users AS A
LEFT JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.user_id = B.user_id;

--Question 7
SELECT A.plan_id,A.plan_name,B.subscription_id,B.user_id
FROM brightlearnsql.joins.table_2_plans AS A
LEFT JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.plan_id = B.plan_id;

--Question 8
SELECT A.show_id,A.show_title,B.session_id,B.watch_minutes
FROM brightlearnsql.joins.table_4_shows AS A
LEFT JOIN brightlearnsql.joins.table_5_viewing_sessions AS B
ON A.show_id = B.show_id;

--Question 9
SELECT A.session_id,A.show_id,A.watch_minutes,B.user_id,B.user_name
FROM brightlearnsql.joins.table_5_viewing_sessions AS A
LEFT JOIN brightlearnsql.joins.table_1_users AS B
ON A.user_id = B.user_id;

--Question 10
SELECT A.user_name,A.country,C.plan_name,C.monthly_price
FROM brightlearnsql.joins.table_1_users AS A
LEFT JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.user_id = B.user_id
LEFT JOIN brightlearnsql.joins.table_2_plans AS C
ON B.plan_id = C.plan_id;

--Part C--FULL OUTER JOIN--
--Question 11
SELECT A.user_id,A.user_name,B.subscription_id,B.start_date
FROM brightlearnsql.joins.table_1_users AS A
FULL OUTER JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.user_id = B.user_id;

--Question 12
SELECT A.plan_id,A.plan_name,B.subscription_id,B.user_id
FROM brightlearnsql.joins.table_2_plans AS A
FULL OUTER JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.plan_id = B.plan_id;

--Question 13
SELECT A.show_id,A.show_title,B.session_id,B.watch_minutes
FROM brightlearnsql.joins.table_4_shows AS A
FULL OUTER JOIN brightlearnsql.joins.table_5_viewing_sessions AS B
ON A.show_id = B.show_id;

--Question 14
SELECT A.user_name,A.user_id,B.session_id,B.show_id,B.watch_minutes
FROM brightlearnsql.joins.table_1_users AS A
FULL OUTER JOIN brightlearnsql.joins.table_5_viewing_sessions AS B
ON A.user_id = B.user_id;

--Question 15
SELECT A.user_id,A.user_name,B.subscription_id,C.plan_id,C.plan_name
FROM brightlearnsql.joins.table_1_users AS A
FULL OUTER JOIN brightlearnsql.joins.table_3_subscriptions AS B
ON A.user_id = B.user_id
FUll OUTER JOIN brightlearnsql.joins.table_2_plans AS C
ON B.plan_id = C.plan_id;


--Bonus challenge answers--
--Q1. user_id 4 and 5
--q2. user_id 6 ( subscription_id 504)
--q3. show_id 701 
--q4. session_id 905
--q5. plan_id 14

--The SQL environment I used was Databricks as I find it easy to engage for me, lve been going through it and I have been exposed to it a lot.
