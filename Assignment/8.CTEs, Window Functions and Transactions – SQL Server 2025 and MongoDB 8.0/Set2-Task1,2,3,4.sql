CREATE DATABASE AirlineBookingDB;
USE AirlineBookingDB;
CREATE TABLE flights (
flight_id INT PRIMARY KEY,
flight_number VARCHAR(20) NOT NULL,
source_city VARCHAR(50),
destination_city VARCHAR(50),
flight_date DATE
);
CREATE TABLE passengers (
passenger_id INT PRIMARY KEY,
passenger_name VARCHAR(100) NOT NULL,
email VARCHAR(100)
);
CREATE TABLE seats (
seat_id INT PRIMARY KEY,
flight_id INT NOT NULL,
seat_number VARCHAR(10) NOT NULL,
seat_class VARCHAR(30),
seat_status VARCHAR(20) DEFAULT 'Available',
fare DECIMAL(10,2) NOT NULL,
FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
UNIQUE (flight_id,seat_number)
);
CREATE TABLE bookings (
booking_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_id INT NOT NULL,
flight_id INT NOT NULL,
seat_id INT NOT NULL,
booking_date DATETIME,
fare DECIMAL(10,2),
booking_status VARCHAR(20),
FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
FOREIGN KEY (seat_id) REFERENCES seats(seat_id),
UNIQUE (seat_id)
);
INSERT INTO flights VALUES
(1,'AI101','Mumbai','Delhi','2026-12-25'),
(2,'AI202','Pune','Bangalore','2026-12-26'),
(3,'AI303','Delhi','Chennai','2026-12-27'),
(4,'AI404','Mumbai','Hyderabad','2026-12-28');
INSERT INTO passengers VALUES
(101,'Aarav Sharma','aarav@gmail.com'),
(102,'Priya Patil','priya@gmail.com'),
(103,'Rohan Desai','rohan@gmail.com'),
(104,'Sneha Joshi','sneha@gmail.com'),
(105,'Neha Kulkarni','neha@gmail.com'),
(106,'Karan Shah','karan@gmail.com'),
(107,'Meera More','meera@gmail.com'),
(108,'Vivek Patil','vivek@gmail.com'),
(109,'Ananya Rao','ananya@gmail.com'),
(110,'Rahul Mehta','rahul@gmail.com');
INSERT INTO seats VALUES
(1,1,'1A','Business','Available',12000),
(2,1,'1B','Business','Available',12000),
(3,1,'2A','Economy','Available',6000),
(4,1,'2B','Economy','Available',6000),
(5,1,'3A','Economy','Available',6000),
(6,2,'1A','Business','Available',10000),
(7,2,'1B','Business','Available',10000),
(8,2,'2A','Economy','Available',5000),
(9,2,'2B','Economy','Available',5000),
(10,2,'3A','Economy','Available',5000),
(11,3,'1A','Business','Available',15000),
(12,3,'1B','Business','Available',15000),
(13,3,'2A','Economy','Available',7000),
(14,3,'2B','Economy','Available',7000),
(15,3,'3A','Economy','Available',7000),
(16,4,'1A','Business','Available',11000),
(17,4,'1B','Business','Available',11000),
(18,4,'2A','Economy','Available',5500),
(19,4,'2B','Economy','Available',5500),
(20,4,'3A','Economy','Available',5500);
INSERT INTO bookings (passenger_id,flight_id,seat_id,booking_date,fare,booking_status) VALUES
(101,1,1,'2026-12-01 10:00:00',12000,'Confirmed'),
(102,1,2,'2026-12-02 11:00:00',12000,'Confirmed'),
(103,1,3,'2026-12-03 12:00:00',6000,'Confirmed'),
(104,1,4,'2026-12-04 13:00:00',6000,'Confirmed'),
(105,2,6,'2026-12-05 10:00:00',10000,'Confirmed'),
(106,2,7,'2026-12-06 11:00:00',10000,'Confirmed'),
(107,2,8,'2026-12-07 12:00:00',5000,'Confirmed'),
(108,3,11,'2026-12-08 10:00:00',15000,'Confirmed'),
(109,3,12,'2026-12-09 11:00:00',15000,'Confirmed'),
(110,3,13,'2026-12-10 12:00:00',7000,'Confirmed');


-- --------------------------------------------------------Set 2, Task 1
DELIMITER //

DROP PROCEDURE IF EXISTS BookFlightSeat//

CREATE PROCEDURE BookFlightSeat(
IN p_PassengerID INT,
IN p_FlightID INT,
IN p_SeatNumber VARCHAR(10)
)
BEGIN
DECLARE v_SeatID INT DEFAULT NULL;
DECLARE v_SeatStatus VARCHAR(20);
DECLARE v_Fare DECIMAL(10,2);
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
ROLLBACK;
RESIGNAL;
END;
START TRANSACTION;
SELECT seat_id,seat_status,fare
INTO v_SeatID,v_SeatStatus,v_Fare
FROM seats
WHERE flight_id=p_FlightID
AND seat_number=p_SeatNumber
FOR UPDATE;
IF v_SeatID IS NULL THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Seat does not exist';
END IF;
IF v_SeatStatus<>'Available' THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Seat is already booked';
END IF;
IF NOT EXISTS(SELECT 1 FROM passengers WHERE passenger_id=p_PassengerID) THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Passenger does not exist';
END IF;
UPDATE seats
SET seat_status='Booked'
WHERE seat_id=v_SeatID;
INSERT INTO bookings(passenger_id,flight_id,seat_id,booking_date,fare,booking_status)
VALUES(p_PassengerID,p_FlightID,v_SeatID,NOW(),v_Fare,'Confirmed');
COMMIT;
END//

DELIMITER ;

CALL BookFlightSeat(101,1,'2A');

SELECT * FROM seats WHERE flight_id=1;
SELECT * FROM bookings;


-- --------------------------------------------------------Set 2, Task 2
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT * FROM seats
WHERE flight_id=1 AND seat_number='2B'
FOR UPDATE;
UPDATE seats
SET seat_status='Booked'
WHERE flight_id=1 AND seat_number='2B';
INSERT INTO bookings(passenger_id,flight_id,seat_id,booking_date,fare,booking_status)
SELECT 101,1,seat_id,NOW(),fare,'Confirmed'
FROM seats
WHERE flight_id=1 AND seat_number='2B';
COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT * FROM seats
WHERE flight_id=1 AND seat_number='2B'
FOR UPDATE;
UPDATE seats
SET seat_status='Booked'
WHERE flight_id=1 AND seat_number='2B';
INSERT INTO bookings(passenger_id,flight_id,seat_id,booking_date,fare,booking_status)
SELECT 102,1,seat_id,NOW(),fare,'Confirmed'
FROM seats
WHERE flight_id=1 AND seat_number='2B';
COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
START TRANSACTION;
SELECT * FROM seats
WHERE flight_id=1 AND seat_number='3A'
FOR UPDATE;
UPDATE seats
SET seat_status='Booked'
WHERE flight_id=1 AND seat_number='3A';
INSERT INTO bookings(passenger_id,flight_id,seat_id,booking_date,fare,booking_status)
SELECT 103,1,seat_id,NOW(),fare,'Confirmed'
FROM seats
WHERE flight_id=1 AND seat_number='3A';
COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
START TRANSACTION;
SELECT * FROM seats
WHERE flight_id=1 AND seat_number='3A'
FOR UPDATE;
UPDATE seats
SET seat_status='Booked'
WHERE flight_id=1 AND seat_number='3A';
INSERT INTO bookings(passenger_id,flight_id,seat_id,booking_date,fare,booking_status)
SELECT 104,1,seat_id,NOW(),fare,'Confirmed'
FROM seats
WHERE flight_id=1 AND seat_number='3A';
COMMIT;



-- --------------------------------------------------------Set 2, Task 3
SELECT f.flight_id,f.flight_number,p.passenger_id,p.passenger_name,b.fare,
RANK() OVER(PARTITION BY f.flight_id ORDER BY b.fare DESC) AS FareRank,
DENSE_RANK() OVER(PARTITION BY f.flight_id ORDER BY b.fare DESC) AS DenseFareRank
FROM bookings b
INNER JOIN flights f ON b.flight_id=f.flight_id
INNER JOIN passengers p ON b.passenger_id=p.passenger_id
WHERE b.booking_status='Confirmed'
ORDER BY f.flight_id,b.fare DESC;



-- --------------------------------------------------------Set 2, Task 4
WITH FlightRevenue AS (
SELECT f.flight_id,f.flight_number,p.passenger_id,p.passenger_name,b.booking_id,b.fare,b.booking_date
FROM bookings b
INNER JOIN flights f ON b.flight_id=f.flight_id
INNER JOIN passengers p ON b.passenger_id=p.passenger_id
WHERE b.booking_status='Confirmed'
)
SELECT flight_id,flight_number,passenger_id,passenger_name,booking_id,fare,booking_date,
SUM(fare) OVER(PARTITION BY flight_id ORDER BY booking_date,booking_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotalRevenue
FROM FlightRevenue
ORDER BY flight_id,booking_date,booking_id;


