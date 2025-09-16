-- 1. Create Database
create database if not exists RideShareDB; 
use RideShareDB;
 
-- 2. Users (Riders) table
create table users(
user_id int auto_increment primary key,
name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15) unique not null,
address text,
created_at timestamp default current_timestamp
);

-- 3. Drivers table
create table drivers(
driver_id int auto_increment primary key,
name varchar(100) not null,
license_number varchar(20) unique not null,
phone varchar(15) unique not null,
avg_rating decimal(2,1) default 0.0
);

-- 4. Vehicles
create table vehicles(
vehicle_id int auto_increment primary key,
driver_id int not null,
model varchar(100),
plate_number varchar(20) unique not null,
capacity int default 4 ,
color varchar(50),
foreign key (driver_id) references drivers(driver_id)
);

-- 5. Driver Availability
create table driver_availability(
driver_id int primary key,
is_available boolean default true,
current_lat decimal(10,6),
current_lng decimal(10,6),
last_seen timestamp default current_timestamp,
foreign key (driver_id) references drivers(driver_id)
);

-- 6. Rides
create table rides(
ride_id int auto_increment primary key,
user_id int not null,
driver_id int,
pickup_location varchar(100) not null,
drop_location varchar(100) not null,
fare decimal(10,2),
status enum('requested','Accepted','Ongoing','Completed','Cancelled') default 'requested',
requested_at timestamp default current_timestamp,
completed_at timestamp null,
foreign key (user_id) references users(user_id),
foreign key(driver_id) references drivers(driver_id)
);

-- 7. payments
create table payments(
payment_id int auto_increment primary key,
ride_id int not null,
amount decimal(10,2) not null,
method enum('UPI','CARD','CASH') not null,
payment_status enum('success','failed','pending') default 'pending',
paid_at timestamp default current_timestamp,
foreign key(ride_id) references rides(ride_id)
);

-- 8. Reviews
create table reviews(
review_id int auto_increment primary key,
ride_id int not null,
rating int check(rating>=1 and rating<=5),
comments text,
created_at timestamp default current_timestamp,
foreign key(ride_id) references rides(ride_id)
);

-- 9. Coupons (Optional)
CREATE TABLE Coupons (
    coupon_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_percent DECIMAL(5,2) CHECK (discount_percent >= 0 AND discount_percent <= 100),
    valid_from DATE,
    valid_to DATE,
    is_active BOOLEAN DEFAULT 1
);

-- 10. Ride_Coupons (Optional)
CREATE TABLE Ride_Coupons (
    ride_id INT NOT NULL,
    coupon_id INT NOT NULL,
    PRIMARY KEY (ride_id, coupon_id),
    FOREIGN KEY (ride_id) REFERENCES Rides(ride_id),
    FOREIGN KEY (coupon_id) REFERENCES Coupons(coupon_id)
);

show tables from RideShareDB;



-- inserting data in tables

-- 1. Users (Riders)
INSERT INTO Users (name, email, phone, address) VALUES
('Rahul Sharma', 'rahul@example.com', '9876543210', 'Delhi, India'),
('Priya Singh', 'priya@example.com', '9123456780', 'Mumbai, India'),
('Amit Verma', 'amit@example.com', '9988776655', 'Hyderabad, India'),
('Sneha Reddy', 'sneha@example.com', '9001122334', 'Bangalore, India');

-- 2. Drivers
INSERT INTO Drivers (name, license_number, phone, avg_rating) VALUES
('Ravi Kumar', 'DL-12345', '9112233445', 4.5),
('Anil Mehta', 'MH-67890', '9223344556', 4.2),
('Sunita Das', 'TS-54321', '9334455667', 4.7);

-- 3. Vehicles
INSERT INTO Vehicles (driver_id, model, plate_number, capacity, color) VALUES
(1, 'Hyundai i20', 'DL01AB1234', 4, 'White'),
(2, 'Maruti Swift', 'MH02XY9876', 4, 'Red'),
(3, 'Toyota Innova', 'TS05PQ4567', 6, 'Black');

-- 4. Driver Availability
INSERT INTO Driver_Availability (driver_id, is_available, current_lat, current_lng) VALUES
(1, 1, 28.6139, 77.2090),   -- Delhi
(2, 1, 19.0760, 72.8777),   -- Mumbai
(3, 0, 17.3850, 78.4867);   -- Hyderabad

-- 5. Rides
INSERT INTO Rides (user_id, driver_id, pickup_location, drop_location, fare, status, completed_at) VALUES
(1, 1, 'Connaught Place, Delhi', 'IGI Airport, Delhi', 450.00, 'COMPLETED', NOW()),
(2, 2, 'Bandra, Mumbai', 'Andheri, Mumbai', 250.00, 'COMPLETED', NOW()),
(3, NULL, 'Charminar, Hyderabad', 'Hitech City, Hyderabad', NULL, 'REQUESTED', NULL),
(4, 3, 'MG Road, Bangalore', 'Kempegowda Airport, Bangalore', 800.00, 'ONGOING', NULL);

-- 6. Payments
INSERT INTO Payments (ride_id, amount, method, payment_status) VALUES
(1, 450.00, 'UPI', 'SUCCESS'),
(2, 250.00, 'CARD', 'SUCCESS');

-- 7. Reviews
INSERT INTO Reviews (ride_id, rating, comments) VALUES
(1, 5, 'Smooth ride, polite driver.'),
(2, 4, 'Good service but a bit late.');

-- 8. Coupons
INSERT INTO Coupons (code, discount_percent, valid_from, valid_to, is_active) VALUES
('WELCOME50', 50, '2025-01-01', '2025-12-31', 1),
('RIDE10', 10, '2025-01-01', '2025-06-30', 1);

-- 9. Ride_Coupons
INSERT INTO Ride_Coupons (ride_id, coupon_id) VALUES
(1, 1),
(2, 2);
 