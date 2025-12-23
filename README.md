# Vehicle Rental System

## Overview
This project demonstrates the database design and SQL query implementation for a simplified Vehicle Rental System.  
It focuses on proper relational database structure, ERD relationships, and commonly used SQL queries.

## Objectives
- Design an ERD with one-to-many and many-to-one relationships  
- Understand and use primary keys and foreign keys  
- Write SQL queries using JOIN, EXISTS, WHERE, GROUP BY, and HAVING  

## Database Design
The system consists of three main tables:

### Users
Stores user information such as name, email, phone number, password, and role (Admin or Customer).  
Each user has a unique email address.

### Vehicles
Stores vehicle details including name, type (car/bike/truck), model, registration number, rental price per day, and availability status.

### Bookings
Stores booking information including which user booked which vehicle, rental start and end dates, booking status, and total cost.

## Relationships
- One User can have many Bookings  
- One Vehicle can have many Bookings  
- Each Booking is linked to exactly one User and one Vehicle  

Primary keys and foreign keys are used to maintain data integrity.

## SQL Queries
The project includes the following SQL queries:
- Retrieve booking information along with customer name and vehicle name using INNER JOIN  
- Find vehicles that have never been booked using NOT EXISTS  
- Retrieve all available vehicles of a specific type using WHERE  
- Find vehicles with more than two bookings using GROUP BY and HAVING  

All SQL queries are included in the `queries.sql` file.

## Tools & Concepts Used
- ERD Design
- PostgreSQL
- Primary Key & Foreign Key
- JOIN, EXISTS, WHERE, GROUP BY, HAVING
