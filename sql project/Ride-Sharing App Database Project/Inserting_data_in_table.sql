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