create database tours_travel_analysis;
select * from tours_travel_bookings_3000;
-- Q1. KPI 
SELECT COUNT(*) AS total_bookings,
       SUM(booking_status='Completed') AS completed,
       SUM(booking_status='Cancelled') AS cancelled,
       SUM(CASE WHEN booking_status='Completed' THEN total_amount END) AS revenue,
       ROUND(AVG(CASE WHEN booking_status='Completed' THEN total_amount END)) AS avg_booking_value,
       SUM(CASE WHEN booking_status='Completed' THEN num_travelers END) AS travelers,
       ROUND(AVG(customer_rating),2) AS avg_rating
FROM tours_travel_bookings_3000;

-- Q2. Which 5 destinations earn the most revenue?
SELECT destination, COUNT(*) AS trips, SUM(total_amount) AS revenue
FROM tours_travel_bookings_3000 WHERE booking_status='Completed'
GROUP BY destination ORDER BY revenue DESC LIMIT 5;


-- Q3. Which are the top 3 destinations within domestic and international travel?
SELECT * FROM (
  SELECT destination_type, destination, SUM(total_amount) AS revenue,
         RANK() OVER (PARTITION BY destination_type ORDER BY SUM(total_amount) DESC) AS rnk
  FROM tours_travel_bookings_3000 WHERE booking_status='Completed'
  GROUP BY destination_type, destination) t
WHERE rnk <= 3;


-- Q4. Which 3 months earned the most revenue?
SELECT DATE_FORMAT(travel_start_date,'%Y-%m') AS ym, SUM(total_amount) AS revenue
FROM tours_travel_bookings_3000 WHERE booking_status='Completed'
GROUP BY ym ORDER BY revenue DESC LIMIT 3;


-- Q5. How do domestic and international trips compare?
SELECT destination_type, COUNT(*) AS bookings,
       ROUND(AVG(price_per_person/duration_days)) AS avg_price_per_day,
       ROUND(AVG(total_amount)) AS avg_booking_value,
       ROUND(AVG(lead_time_days)) AS avg_lead_days
FROM tours_travel_bookings_3000 GROUP BY destination_type;


-- Q6. Which destinations lose the most revenue to cancellations?
SELECT destination,
       SUM(CASE WHEN booking_status='Cancelled' THEN total_amount END) AS cancelled_value,
       SUM(refund_amount) AS refunded,
       ROUND(100*SUM(booking_status='Cancelled')/COUNT(*),1) AS cancel_pct
FROM tours_travel_bookings_3000 GROUP BY destination ORDER BY cancelled_value DESC LIMIT 5;


-- Q7. Does a better hotel category get better ratings?
SELECT hotel_category, ROUND(AVG(customer_rating),3) AS avg_rating,
       COUNT(customer_rating) AS reviews, ROUND(AVG(total_amount)) AS avg_booking_value
FROM tours_travel_bookings_3000 GROUP BY hotel_category ORDER BY avg_rating desc;


-- Q8. How much do discounts cost, and do they reduce cancellations?
SELECT discount_pct, COUNT(*) AS bookings,
       SUM(price_per_person*num_travelers - total_amount) AS discount_given,
       ROUND(100*AVG(booking_status='Cancelled'),1) AS cancel_pct
FROM tours_travel_bookings_3000 GROUP BY discount_pct ORDER BY discount_pct;


-- Q9. Who are the top 5 customers by lifetime value?
SELECT customer_id, customer_name, COUNT(*) AS trips, SUM(total_amount) AS ltv
FROM tours_travel_bookings_3000 WHERE booking_status='Completed'
GROUP BY customer_id, customer_name ORDER BY ltv DESC LIMIT 5;








