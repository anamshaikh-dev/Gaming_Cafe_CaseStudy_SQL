create database Gaming_Cafe;
use Gaming_Cafe;


#Table1 : Customers
#Q1 Write the CREATE TABLE statement for customers. customer_id should auto-increment, full_name and signup_date must not be empty, and email must be unique.
create table customers(
    customer_id int auto_increment primary key,
    full_name varchar(50) not null,
    email varchar(40) unique,
    phone int,
    signup_date date not null
);

#Table2 : memberships
create table memberships (
    membership_id int primary key auto_increment,
    customer_id int not null,
    tier varchar(40) not null,
    monthly_fee int not null,
    foreign key (customer_id) references customers(customer_id)
);

#Table3 : stations
#Q2 Write the CREATE TABLE statement for stations. station_name must be unique, and console_type and hourly_rate must not be empty.
create table stations(
	station_id int primary key auto_increment,
	station_name varchar(100) unique, 
	console_type varchar(50) not null, 
	hourly_rate int not null);

#Table4:Booking
#Q3 Write the CREATE TABLE statement for bookings. It must reference customers and stations using foreign keys.
create table bookings(
	bookings_id int primary key auto_increment,
	customer_id int not null, 
	station_id int not null,
	start_time datetime not null, 
	duration_minutes int not null,
	foreign key (customer_id) references customers(customer_id),
	FOREIGN KEY (station_id) references stations(station_id)
);

#Table5:snacks
create table snacks(
	snack_id int primary key auto_increment,
	snack_name varchar(50) not null,
	price int not null
); 

#Table6:Orders
#Q4 Write the CREATE TABLE statement for orders. It must reference customers and snacks using foreign keys.
create table orders(
order_id int primary key not null auto_increment, 
   customer_id int,
   snack_id int,
   quantity int, 
   order_date date,
   foreign key(customer_id) references customers(customer_id),
   foreign key(snack_id) references snacks(snack_id)
);

#Table7:Games
create table games (
    game_id int primary key auto_increment,
    title varchar(100) not null,
    genre varchar(50) not null,
    age_rating varchar(20) not null
);
alter table customers
modify phone varchar(10);

-- CUSTOMERS
INSERT INTO customers (full_name, email, phone, signup_date) VALUES
('Anam Shaikh',  'anam@mail.com',  '702868600', '2026-12-11'),
('Priya Sharma ','priya@mail.com',  '9822222222', '2024-02-10'),
('Kabir Singh',   'kabir@mail.com',  '9833333333', '2024-02-28'),
('Sneha Iyer',    'sneha@mail.com',  '9844444444', '2024-03-05'),
('Karan Mehta',   'karan@mail.com',  NULL,         '2024-03-22');

UPDATE customers
SET full_name = CASE customer_id
    WHEN 6 THEN 'Aarav Sharma'
    WHEN 7 THEN 'Priya Nair'
    WHEN 8 THEN 'Rahul Verma'
END,
email = CASE customer_id
    WHEN 6 THEN 'aarav@mail.com'
    WHEN 7 THEN 'priya@mail.com'
    WHEN 8 THEN 'rahul@mail.com'
END,
phone = CASE customer_id
    WHEN 6 THEN '9811111111'
    WHEN 7 THEN '9822222222'
    WHEN 8 THEN '9833333333'
END,
signup_date = CASE customer_id
    WHEN 6 THEN '2024-01-15'
    WHEN 7 THEN '2024-02-10'
    WHEN 8 THEN '2024-02-28'
END
WHERE customer_id IN (6, 7, 8);

UPDATE customers
SET full_name = 'Aarav Sharma'
WHERE full_name = 'Anam Shaikh';

select * from customers;

-- MEMBERSHIPS
INSERT INTO memberships (customer_id, tier, monthly_fee)
VALUES
(6, 'Gold', 999),
(7, 'Silver', 499),
(8, 'Gold', 999);

-- STATIONS
INSERT INTO stations (station_name, console_type, hourly_rate) VALUES
('Station A', 'PS5',   150),
('Station B', 'PS5',   150),
('Station C', 'Xbox',  120),
('Station D', 'PC',    200);

-- GAMES
INSERT INTO games (title, genre, age_rating) VALUES
('FIFA 24',        'Sports',   'E'),
('God of War',     'Action',   'M'),
('Minecraft',      'Sandbox',  'E'),
('Spider-Man 2',   'Action',   'T');

INSERT INTO bookings (customer_id, station_id, start_time, duration_minutes)
VALUES
(6, 1, '2024-06-01 10:00:00', 60),
(7, 3, '2024-06-01 11:00:00', 90),
(6, 2, '2024-06-02 14:00:00', 120),
(8, 4, '2024-06-02 16:00:00', 60),
(7, 1, '2024-06-03 09:00:00', 30);

-- SNACKS
INSERT INTO snacks (snack_name, price) VALUES
('Cola',         60),
('Nachos',      120),
('Popcorn',      80),
('Energy Drink',100);

-- ORDERS
INSERT INTO orders (customer_id, snack_id, quantity, order_date)
VALUES
(6, 2, 2, '2024-06-01'),
(7, 1, 1, '2024-06-01'),
(6, 3, 1, '2024-06-02'),
(9, 1, 3, '2024-06-03');

#Q5--The owner tries to insert two customers with the same email. Which constraint stops this, and why is that useful for a real business?
-- UNIQUE constraint because it helps to prevent duplicate emails & help to avoid confusion between two cutomers


#Q6 Add a new customer: Meera Joshi, meera@mail.com, phone 9855555555, signup date today.
	insert into customers(full_name, email, phone, signup_date) 
	values("Meera Joshi", "meera@mail.com","9855555555",'2026-12-11' );
    

#Q7 Add a new station: Station E, console Switch, hourly rate 100.
	insert into stations(station_name, console_type, hourly_rate) values('Station E','switch',100);
    
    

#Q8 Karan Mehta just got a phone number 9866666666. Update his record.
	update customers set phone = "9866666666" where full_name = "Karan Mehta";
    
    

#Q9 The café is discontinuing Popcorn. Delete it from snacks. (Before deleting, think: does any order reference it?)
	SELECT * FROM orders
	WHERE snack_id = 3;
    
    DELETE FROM snacks WHERE snack_id = 3;
    #Popcorn cannot be deleted because it is already used in orders. The Foreign Key constraint prevents deletion and protects order records.
    
    #update snacks table
	ALTER TABLE snacks
	ADD status VARCHAR(20) DEFAULT 'Available';

	update snacks
	set status = 'discontinued'
	where snack_name = 'Popcorn';
    
    select * from snacks;
    
    
    
#Q10 Increase the hourly rate of all PS5 stations by 20.

	update stations set hourly_rate = hourly_rate + 20 where console_type = "PS5";
	select * from stations;
    
    
    
#Q11 List every customer's name with their membership tier. Include customers who don't have a membership (show NULL for tier).
	SELECT c.full_name, m.tier	FROM customers c
	LEFT JOIN memberships m
	ON c.customer_id = m.customer_id;
    
    
    
#Q12 Show each booking's ID, customer's full name, station name, and duration — for bookings lasting more than 60 minutes.
	SELECT b.bookings_id, c.full_name, s.station_name, b.duration_minutes
	FROM bookings b
	JOIN customers c ON b.customer_id = c.customer_id
	JOIN stations s ON b.station_id = s.station_id
	WHERE b.duration_minutes > 60;
    
    
#Q13 List all Gold memberships with the customer's name and monthly fee.
   SELECT
    c.full_name,
    m.tier,
    m.monthly_fee
	FROM customers c
	INNER JOIN memberships m
    ON c.customer_id = m.customer_id
	WHERE m.tier = 'Gold';
    
    
    
#Q14 Show every snack order: customer name, snack name, quantity, and order date.
select c.full_name,
       s.snack_name,
       o.quantity,
       o.order_date
	from orders o inner join customers c on o.customer_id = c.customer_id
	inner join snacks s on o.snack_id = s.snack_id; 
    
#Q15 Calculate the total amount each customer spent on bookings (hourly_rate × duration_minutes / 60). 
--   show customer name and total, only for customers who booked at least once.

	SELECT c.full_name,
		   SUM(hourly_rate * duration_minutes / 60) AS Total
	FROM customers c
	INNER JOIN bookings b ON c.customer_id = b.customer_id
	INNER JOIN stations s ON s.station_id = b.station_id
	GROUP BY c.customer_id, c.full_name;
    
#Q16 Which stations have never been booked? (Hint: LEFT JOIN + IS NULL.)
	select s.station_name
	from stations s left join bookings b 
	on s.station_id = b.station_id where b.station_Id is null;
    
    
#Q17--List all customers and the snacks they ordered — customers who ordered nothing must still appear.
	SELECT c.full_name, s.snack_name
	FROM customers c
	LEFT JOIN orders o ON c.customer_id = o.customer_id
	LEFT JOIN snacks s ON o.snack_id = s.snack_id;
    
#Q18 For each booking, produce a line like: Aarav Sharma booked Station A on 2024-06-01. (Use CONCAT and DATE().)
    SELECT CONCAT(c.full_name, ' booked ', s.station_name, ' on ', DATE(b.start_time)) AS booking_details
	FROM bookings b
	INNER JOIN customers c ON b.customer_id = c.customer_id
	INNER JOIN stations s ON b.station_id = s.station_id;
     
     
     
#Q19 Show all customers who placed more than one snack order. (Join + GROUP BY + HAVING.)
	SELECT c.full_name, COUNT(o.order_id) AS total_orders
	FROM customers c
	INNER JOIN orders o ON c.customer_id = o.customer_id
	GROUP BY c.customer_id, c.full_name
	HAVING COUNT(o.order_id) > 1;



#Q20 Challenge: One report showing every customer name, their membership tier (if any), and how many bookings they've made (0 if none). (Hint: two LEFT JOINs + COUNT.)
	SELECT c.full_name,
		   m.tier,
		   COUNT(b.bookings_id) AS total_bookings
	FROM customers c
	LEFT JOIN memberships m ON c.customer_id = m.customer_id
	LEFT JOIN bookings b ON c.customer_id = b.customer_id
	GROUP BY c.customer_id, c.full_name, m.tier;
    
    
    


    

    
		






