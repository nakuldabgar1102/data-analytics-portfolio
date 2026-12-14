alter table 1759923529888_passangers rename passangers;
alter table 1759923531766_rides rename rides;
alter table 1769853164314_drivers rename drivers;
alter table passangers rename passengers;


select * from passangers;
select * from drivers;
select * from rides;



-- Basic Level:


-- What are & how many unique pickup locations are there in the dataset?
select distinct pickup_location from rides;

-- What is the total number of rides in the dataset?
select count(*) as total_rides from rides;

-- Calculate the average ride duration.
select avg(ride_duration) as average_ride_duration from rides;

-- List the top 5 drivers based on their total earnings.
select driver_name, earnings from drivers order by earnings desc limit 5;

-- Calculate the total number of rides for each payment method.
select payment_method, count(*) as total_rides from rides group by payment_method;

-- Retrieve rides with a fare amount greater than 20.
select * from rides where fare_amount > 20;

-- Identify the most common pickup location.
select pickup_location, count(*) as total_rides from rides group by pickup_location order by total_rides desc limit 1;


-- Calculate the average fare amount.
select avg(fare_amount) as 'average_fare_amount' from rides;

-- List the top 10 drivers with the highest average ratings.
select * from drivers order by rating desc limit 10;

-- Calculate the total earnings for all drivers.
select sum(earnings) as total_earnings from drivers;

-- How many rides were paid using the "Cash" payment method?
select count(*) as cash_rides from rides where payment_method = 'cash';

-- Calculate the number of rides & average ride distance for rides originating from the 'Dhanbad' pickup location.
select count(*) as 'total_rides', avg(ride_distance) as 'average_ride_distance' from rides where pickup_location = 'dhanbad';

-- Retrieve rides with a ride duration less than 10 minutes.
select * from rides where ride_duration < 10;

-- List the passengers who have taken the most number of rides.
select passenger_name, total_rides from passengers order by total_rides desc;

-- Calculate the total number of rides for each driver in descending order.
select drivers.driver_id, driver_name, count(ride_id) as total_rides from drivers join rides 
on drivers.driver_id = rides.driver_id 
group by drivers.driver_id, driver_name 
order by total_rides desc;

-- Identify the payment methods used by passengers who took rides from the 'Gandhinagar' pickup location
select distinct payment_method from rides where pickup_location = 'gandhinagar';

-- Calculate the average fare amount for rides with a ride distance greater than 10.
select avg(fare_amount) as average_fare_amount from rides where ride_distance > 10;

-- List the drivers in descending order accordinh to their total number of rides.
select driver_name, total_rides from drivers order by total_rides desc;

-- Calculate the percentage distribution of rides for each pickup location.


-- Retrieve rides where both pickup and dropoff locations are the same.
select * from rides where pickup_location = dropoff_location;


-- Intermediate Level:


-- List the passengers who have taken rides from at least 300 different pickup locations.
select p.passenger_id, p.passenger_name, count(distinct r.pickup_location) as 'total locations' from passengers p join rides r 
on p.passenger_id = r.passenger_id 
group by p.passenger_id, p.passenger_name 
having count(distinct r.pickup_location) >= 300;

-- Calculate the average fare amount for rides taken on weekdays.
select avg(fare_amount) as 'average fare' from rides where dayofweek(ride_timestamp) between 2 and 6;

-- Identify the drivers who have taken rides with distances greater than 19.
select distinct d.driver_id, d.driver_name from drivers d join rides r 
on d.driver_id = r.driver_id 
where r.ride_distance > 19;

-- Calculate the total earnings for drivers who have completed more than 100 rides.
select d.driver_id, d.driver_name, d.earnings as 'total earnings' from drivers d join rides r 
on d.driver_id = r.driver_id 
group by d.driver_id, d.driver_name,d.earnings 
having count(r.ride_id) > 100;

-- Retrieve rides where the fare amount is less than the average fare amount.
select * from rides where fare_amount < (select avg(fare_amount) from rides);

-- Calculate the average rating of drivers who have driven rides with both 'Credit Card' and 'Cash' payment methods.
select avg(rating),drivers.driver_id,driver_name from drivers inner join rides
on drivers.driver_id = rides.driver_id where payment_method  in ('cash','credit card')
group by driver_id,driver_name;

-- List the top 3 passengers with the highest total spending.
select * from passengers order by total_spent desc limit 3;

-- Calculate the average fare amount for rides taken during different months of the year.
select month(ride_timestamp) as 'month', avg(fare_amount) as 'average fare' from rides 
group by month(ride_timestamp) 
order by month;

-- Identify the most common pair of pickup and dropoff locations.
select pickup_location, dropoff_location, count(*) as 'total rides' from rides 
group by pickup_location, dropoff_location 
order by count(*) desc limit 1;

-- Calculate the total earnings for each driver and order them by earnings in descending order.
select * from drivers order by earnings desc;

-- List the passengers who have taken rides on their signup date.
select distinct p.passenger_id, p.passenger_name from passengers p join rides r 
on p.passenger_id = r.passenger_id 
where date(r.ride_timestamp) = p.signup_date;

-- Calculate the average earnings for each driver and order them by earnings in descending order.
select driver_id,driver_name,avg(earnings) from drivers 
group by driver_id,driver_name 
order by avg(earnings) desc;

-- Retrieve rides with distances less than the average ride distance.
select * from rides where ride_distance < (select avg(ride_distance) from rides);

-- List the drivers who have completed the least number of rides.
select d.driver_id, d.driver_name, count(r.ride_id) as 'total rides' from drivers d left join rides r 
on d.driver_id = r.driver_id 
group by d.driver_id, d.driver_name 
order by 'total rides' limit 1;


-- Calculate the average fare amount for rides taken by passengers who have taken at least 20 rides.
select avg(r.fare_amount) as 'average fare' from rides r join passengers p 
on r.passenger_id = p.passenger_id 
where p.total_rides >= 20;

-- Identify the pickup location with the highest average fare amount.
select pickup_location, avg(fare_amount) as 'average fare' from rides 
group by pickup_location 
order by 'average fare' desc limit 1;

-- Calculate the average rating of drivers who completed at least 100 rides.
select avg(rating) as 'average rating' from drivers where total_rides >= 100;

-- List the passengers who have taken rides from at least 5 different pickup locations.
select p.passenger_id, p.passenger_name, count(distinct r.pickup_location) as 'total locations' from passengers p join rides r 
on p.passenger_id = r.passenger_id 
group by p.passenger_id, p.passenger_name 
having count(distinct r.pickup_location) >= 5;

-- Calculate the average fare amount for rides taken by passengers with ratings above 4.
select avg(r.fare_amount) as 'average fare' from rides r join passengers p 
on r.passenger_id = p.passenger_id
where p.rating > 4;

-- Retrieve rides with the shortest ride duration in each pickup location.
select ride_id, pickup_location, min(ride_duration) from rides group by pickup_location,ride_id
order by min(ride_duration);


-- Advanced Level:


-- List the drivers who have driven rides in all pickup locations.
select d.driver_id, d.driver_name from drivers d join rides r 
on d.driver_id = r.driver_id 
group by d.driver_id, d.driver_name 
having count(distinct r.pickup_location);

-- Calculate the average fare amount for rides taken by passengers who have spent more than 300 in total.
select avg(r.fare_amount) as 'average fare' from rides r join passengers p 
on r.passenger_id = p.passenger_id
where p.total_spent > 300;

-- List the bottom 5 drivers based on their average earnings.
select d.driver_id, d.driver_name, avg(r.fare_amount) as 'average earnings' from drivers d join rides r 
on d.driver_id = r.driver_id 
group by d.driver_id, d.driver_name 
order by avg(r.fare_amount) limit 5;

-- Calculate the sum fare amount for rides taken by passengers who have taken rides in different payment methods.
select p.passenger_id, p.passenger_name, sum(r.fare_amount) as 'total fare' from passengers p join rides r 
on p.passenger_id = r.passenger_id 
where count(distinct payment_method) > 1) 
group by p.passenger_id, p.passenger_name;

-- Retrieve rides where the fare amount is significantly above the average fare amount.
select * from rides where fare_amount > (select avg(fare_amount) from rides);

-- List the drivers who have completed rides on the same day they joined.
select distinct d.driver_id, d.driver_name from drivers d join rides r 
on d.driver_id = r.driver_id 
where r.ride_timestamp = d.join_date;

-- Calculate the average fare amount for rides taken by passengers who have taken rides in different payment methods.
select avg(r.fare_amount) as 'average fare' from rides r 
where count(distinct payment_method) > 1);

-- Identify the pickup location with the highest percentage increase in average fare amount compared to the overall average fare.
select pickup_location,
          (
               avg(fare_amount) - (select avg(fare_amount) from rides)
          ) / (select avg(fare_amount) from rides) * 100 as Percentage_increase
from rides
group by pickup_location
order by percentage_increase desc
limit 1;


-- Retrieve rides where the dropoff location is the same as the pickup location.
select * from rides where pickup_location = dropoff_location;

-- Calculate the average rating of drivers who have driven rides with varying pickup locations.


select avg(d.rating) as avg_driver_rating
from drivers d
where d.driver_id in(
    select driver_id
    from rides
    group by driver_id
    having count(distinct pickup_location) > 1
);











select * from passangers;
select * from drivers;
select * from rides;

# show me those drivers who earn least amount of money
select driver_id,round(sum(fare_amount)) from rides r 
group by driver_id order by round(sum(fare_amount))


# show me those drivers who has taken number of rides
select driver_id,count(*) from rides r 
group by driver_id 


select driver_id DriversID,
       count(ride_id) Total_Rides
from rides
group by driver_id
order by Total_Rides;

 

select min(Total_Rides) 
from (
   select driver_id DriversID,
       count(ride_id) Total_Rides
   from rides
   group by driver_id
   order by Total_Rides
) x;


select d.driver_id DriverID,
       d.driver_name Drivers,
       count(r.ride_id) Total_Rides
from drivers d
inner join rides r
on d.driver_id = r.driver_id 
group by d.driver_id, d.driver_name
having count(r.ride_id) = (
   select min(Total_Rides) 
   from (
       select driver_id DriversID,
              count(ride_id) Total_Rides
       from rides
       group by driver_id
       order by Total_Rides
   ) x
) ;







