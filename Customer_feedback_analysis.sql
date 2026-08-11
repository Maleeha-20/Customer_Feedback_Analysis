CREATE DATABASE customer_feedback;
USE customer_feedback;
SELECT * FROM customer_feedback_dataset;

SELECT Order_date 
FROM customer_feedback_dataset;

ALTER TABLE customer_feedback_dataset
ADD COLUMN Order_date_new DATE ;

UPDATE customer_feedback_dataset
SET order_date_new = STR_TO_DATE(Order_date,'%m/%d/%Y');

# Total feedback count
SELECT COUNT(*)
FROM customer_feedback_dataset;

# sentiment count
SELECT Sentiment, COUNT(*) AS total_count
FROM customer_feedback_dataset
GROUP BY sentiment;

SELECT Sentiment, COUNT(*) AS total_count
FROM customer_feedback_dataset
GROUP BY sentiment;

# sentiment percentage
SELECT sentiment,COUNT(*) AS total_count,ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS percentage
FROM customer_feedback_dataset
GROUP BY sentiment
ORDER BY percentage DESC;

# Average customer rating
SELECT ROUND(AVG(Rating),2) AS avg_rating
FROM customer_feedback_dataset;

#FEEDBACK_TOPICS FOR NEGATIVE REVIEWS
SELECT Feedback_Topic,COUNT(*) AS count, ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100,2) AS percentage
FROM customer_feedback_dataset
WHERE Sentiment = 'Negative'
GROUP BY Feedback_Topic
ORDER BY percentage DESC;

#CATEGORY WISE NEGATIVE REVIEW
SELECT category,COUNT(*) AS total_reviews,ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS percentage
FROM customer_feedback_dataset
WHERE sentiment = 'Negative'
GROUP BY category
ORDER BY percentage DESC;

SELECT  feedback_topic,COUNT(*) AS total_reviews,ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS percentage
FROM customer_feedback_dataset
WHERE sentiment = 'Negative'
AND category ='Clothing'
GROUP BY feedback_topic
ORDER BY percentage DESC;

SELECT state, COUNT(*) AS total_reviews,ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS percentage
FROM customer_feedback_dataset
WHERE sentiment ='Negative'
GROUP BY state
ORDER BY percentage DESC;

SELECT product_name, COUNT(*) AS total_reviews
FROM customer_feedback_dataset
WHERE sentiment ='Negative'
GROUP BY product_name
ORDER BY total_reviews DESC
LIMIT 5;

SELECT Delivery_Method, ROUND(AVG(Rating),2)
FROM customer_feedback_dataset
GROUP BY Delivery_Method
ORDER BY ROUND(AVG(Rating),2) DESC;

SELECT
    feedback_topic,
    COUNT(*) AS total_reviews,
    ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS percentage
FROM customer_feedback_dataset
WHERE sentiment = 'Negative'
  AND delivery_method = 'Standard'
GROUP BY feedback_topic
ORDER BY percentage DESC;

SELECT product_name,COUNT(*) as total_count
FROM customer_feedback_dataset
WHERE Feedback_Topic ='Product Quality' And Sentiment ='Negative'
GROUP BY product_name
ORDER BY total_count DESC
LIMIT 5;


SELECT category,COUNT(*) as complaint_count
FROM customer_feedback_dataset
WHERE Feedback_Topic ='Product Quality' AND Sentiment ='Negative'
GROUP BY category
ORDER BY complaint_count DESC;

SELECT state, COUNT(*)
FROM customer_feedback_dataset
WHERE Feedback_Topic ='Product Quality' AND Sentiment ='Negative'
GROUP BY  state
ORDER BY COUNT(*) DESC
LIMIT 5;

SELECT product_name,category ,COUNT(*)
FROM customer_feedback_dataset
WHERE sentiment ='negative' AND Feedback_Topic = 'product Quality'
GROUP BY product_name, category
ORDER BY COUNT(*) DESC
LIMIT 5;


SELECT ROUND(AVG(Rating),2) AS avg_rating, Feedback_Topic
FROM customer_feedback_dataset
GROUP BY Feedback_Topic
ORDER BY AVG(Rating)
LIMIT 5;










