create database ola ;
use ola ;

create view successful_bookings as
select * from ola.bookings 
where booking_status = 'success' ;

#1  Retrieve all successful bookings
select *from successful_bookings ;

create view ride_distance_for_each_vehicle as
select vehicle_type ,AVG(Ride_distance)
AS avg_distance from bookings 
group by vehicle_type ;

# 2 Find the average ride distance for each vehicle type

select * from ride_distance_for_each_vehicle ;


create view canceled_rides_by_customer as
select count(*) from ola.bookings 
where booking_status ='canceled by customer';

# 3 Get the total number of cancelled rides by customers
select * from canceled_rides_by_customer ;


create view top_10_customers as
select customer_id , count(Booking_id) as total_riders
from bookings
group by customer_id
order by total_riders desc limit 10 ;

#4 List the top 10 customers who booked the highest number of rides
select * from top_10_customers ;



create view rides_canceled_by_drivers_p_c_issues as
select count(*) from bookings 
where canceled_rides_by_driver = 'Personal & Car related issue';

#5 Get the number of rides cancelled by drivers due to personal and car-related issues
select * from rides_canceled_by_drivers_p_c_issues ;


create view max_min_driver_rating as
select max(driver_ratings) as maxratings,
min(driver_ratings) as minratings
from bookings where vehicle_type = 'auto' ;

# 6 Find the maximum and minimum driver ratings for Prime Sedan bookings
select * from max_min_driver_rating ;



create view cash_payment as
select * from bookings where payment_method ='cash' ;

#7 Retrieve all rides where payment was made using UPI
select * from cash_payment ;

create view avg_customer_rating as
select vehicle_type,avg(Customer_Rating) as avg_customer_rating
from bookings
group by vehicle_type ;

#8 Find the average customer rating per vehicle type
select * from avg_customer_rating ;


create view total_successsful_rides as
select sum(Booking_value)  as total_successful_value 
from bookings 
where booking_status = 'success';

# 9 Calculate the total booking value of rides completed successfully
select * from total_successsful_rides ;


create view in_complete_rides_reason as
select booking_id ,incomplete_rides_reason
from bookings
where incomplete_rides = 'yes' ;

# 10 List all incomplete rides along with the reason
select * from in_complete_rides_reason ;