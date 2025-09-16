-- Ride-Sharing SQL Practice Queries 

use ridesharedb;

-- 1️ List all rides with rider and driver names

select * from rides;

select r.ride_id as ride_id,u.name as rider_name,
d.name as driver_name,r.status as ride_status,r.fare as fare_for_ride
from rides r
join users u on r.user_id=u.user_id
left join drivers d on r.driver_id=d.driver_id order by r.ride_id;

-- 2️ Show all available drivers 

select * from driver_availability;

select d.name,da.is_available , da.current_lat, da.current_lng
from drivers d
inner join driver_availability da 
on d.driver_id=da.driver_id where da.is_available=true;


-- 3) Find top earning drivers
select * from rides;

select d.driver_id,
d.name as driver_name,
sum(r.fare) as total_earnings
from drivers d
join rides r on d.driver_id=r.driver_id
where r.status='completed'
group by d.driver_id,d.name
order by total_earnings desc;

-- 4)Find riders who booked the most rides

select u.user_id,u.name,count(r.ride_id) as total_rides
from users u
inner join rides r on r.ride_id=u.user_id
group by u.user_id;

--  5️)Calculate total revenue

select sum(amount) as total_revenue from payments where payment_status='success';

-- 6)Average rating of each driver 

select d.driver_id,d.name,avg(rev.rating)
from drivers d
inner join reviews rev on d.driver_id=(select r.driver_id from rides r where r.ride_id=rev.ride_id)
group by d.driver_id; 

-- 7️)Find rides with applied coupons

select rc.ride_id ,u.name,c.code as coupon_code,c.discount_percent as discount
from ride_coupons rc
inner join coupons c on c.coupon_id=rc.coupon_id
inner join rides r on r.ride_id=rc.ride_id
inner join users u on u.user_id=r.user_id;


-- 8) List ongoing rides

select r.ride_id ,u.name as rider,r.status as ride_status,d.name,r.pickup_location,r.drop_location
from rides r
inner join users u on r.user_id=u.user_id
inner join drivers d on r.driver_id=d.driver_id
where status='ongoing';

-- 9) Drivers without any rides

select * from rides;
select * from drivers;

select d.name
from drivers d
inner join rides r on r.driver_id=d.driver_id
where r.ride_id=null;

-- 10) Rides and fare above a certain amount (e.g., 500)
select r.ride_id,u.name  AS rider_name,r.fare 
from rides r inner join users u on r.user_id=u.user_id
where r.fare>500;

-- 11) monthly revenue report
 select date_format(p.paid_at,'%y-%m') as month,
 sum(p.amount) as revenue
 from payments p
 where p.payment_status='success'
 group by month
 order by month desc;
 
-- 12) Most common pickup locations

select pickup_location,count(pickup_location) AS total_rides
from rides group by pickup_location
order by total_rides desc ;

-- 13)Completed rides with ratings 

select r.ride_id,u.name as rider_name,d.name as driver_name,r.status,rev.rating,rev.comments
from rides r
inner join users u on r.user_id=u.user_id
inner join reviews rev on rev.ride_id=r.ride_id
inner join drivers d on d.driver_id=r.driver_id where r.status='completed'; 

-- 14) Average fare per driver

select d.name,avg(r.fare) as average
from drivers d 
inner join rides r on r.driver_id=d.driver_id
where r.status='completed'
group by r.driver_id; 

-- 15) Cancelled rides report

select r.ride_id,u.user_id as rider,d.name as driver_name,r.status as ride_status
from rides r
inner join users u on r.user_id=u.user_id
inner join drivers d on r.driver_id=r.driver_id
where status='cancelled'; 
