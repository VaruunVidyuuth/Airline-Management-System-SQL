-- Create Database

CREATE DATABASE AirlineDB;

-- Use Database

USE AirlineDB;

-- Create Flight Table
CREATE TABLE Flight (
    Flight_ID INT PRIMARY KEY,
    Flight_Name VARCHAR(100),
    Source VARCHAR(50),
    Destination VARCHAR(50),
    Departure_Time DATETIME,
    Arrival_Time DATETIME,
    Total_Seats INT,
    Available_Seats INT
);
-- Insert into Flight
INSERT INTO Flight
VALUES
(101, 'Air India AI101', 'Chennai', 'Delhi', '2026-07-10 08:00:00', '2026-07-10 10:30:00', 180, 150),
(102, 'IndiGo 6E202', 'Mumbai', 'Bangalore', '2026-07-11 09:15:00', '2026-07-11 11:00:00', 200, 175),
(103, 'SpiceJet SG303', 'Hyderabad', 'Kolkata', '2026-07-12 07:45:00', '2026-07-12 10:15:00', 160, 120);

-- Create Passenger Table
CREATE TABLE Passenger (
    Passenger_ID INT PRIMARY KEY,
    Passenger_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    Phone VARCHAR(15),
    Email VARCHAR(100),
    Passport_No VARCHAR(20)
);

-- Insert into Passenger
INSERT INTO Passenger
VALUES
(1, 'Rahul Sharma', 'Male', 28, '9876543210', 'rahul@gmail.com', 'P123456'),
(2, 'Priya Singh', 'Female', 25, '9876501234', 'priya@gmail.com', 'P234567'),
(3, 'Arun Kumar', 'Male', 35, '9123456789', 'arun@gmail.com', 'P345678');


-- Create Reservation Table
CREATE TABLE Reservation (
    Reservation_ID INT PRIMARY KEY,
    Flight_ID INT,
    Passenger_ID INT,
    Reservation_Date DATE,
    Seat_No VARCHAR(10),
    Class VARCHAR(20),
    Fare DECIMAL(10,2),
    Status VARCHAR(20),

    FOREIGN KEY (Flight_ID) REFERENCES Flight(Flight_ID),
    FOREIGN KEY (Passenger_ID) REFERENCES Passenger(Passenger_ID)
);

INSERT INTO Reservation
VALUES
(1001, 101, 1, '2026-07-05', '12A', 'Economy', 6500.00, 'Confirmed'),
(1002, 102, 2, '2026-07-06', '5C', 'Business', 12500.00, 'Confirmed'),
(1003, 103, 3, '2026-07-07', '18F', 'Economy', 7200.00, 'Waiting');


SELECT * FROM Flight,Passenger,Reservation;

-- RIGHT JOIN
 
SELECT 
    p.Passenger_ID,
    p.Passenger_Name,
    r.Reservation_ID,
    r.Seat_No,
    r.Class,
    r.Status
FROM Passenger p
RIGHT JOIN Reservation r
ON p.Passenger_ID = r.Passenger_ID;

-- LEFT JOIN 

SELECT 
    p.Passenger_ID,
    p.Passenger_Name,
    r.Reservation_ID,
    r.Seat_No,
    r.Class,
    r.Status
FROM Passenger p
LEFT JOIN Reservation r
ON p.Passenger_ID = r.Passenger_ID;


SELECT COUNT(*) AS Total_Passengers
FROM Passenger;

SELECT COUNT(*) AS Total_Reservations
FROM Reservation;


SELECT SUM(Fare) AS Total_Revenue
FROM Reservation;

SELECT AVG(Fare) AS Average_Fare
FROM Reservation;


 
SELECT Flight_ID, COUNT(*) AS Total_Reservations
FROM Reservation
GROUP BY Flight_ID;

SELECT Flight_ID, SUM(Fare) AS Total_Revenue
FROM Reservation
GROUP BY Flight_ID;


