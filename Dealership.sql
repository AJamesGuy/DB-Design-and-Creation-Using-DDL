--+++++++++++++++++++++++++++++++++++++++++++++++++-

-- ***DROP TABLES*** -- 
-- DROP TABLE IF EXISTS salesperson;
-- DROP TABLE IF EXISTS customer;
-- DROP TABLE IF EXISTS car;
-- DROP TABLE IF EXISTS invoice;
-- DROP TABLE IF EXISTS mechanic;
-- DROP TABLE IF EXISTS service_ticket;
-- DROP TABLE IF EXISTS mechanic_service_ticket;

--+++++++++++++++++++++++++++++++++++++++++++++++++++-


-- Salesperson Table
CREATE TABLE salesperson (
    salesperson_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);


-- Customer Table
CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(20),
    zip_code INTEGER
);

-- Car table
CREATE TABLE car (
    car_VIN VARCHAR(17) PRIMARY KEY,
    salesperson_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    make VARCHAR(50),
    model VARCHAR(50),
    year INTEGER,
    cost DECIMAL(10, 2),
    is_new BOOLEAN,
    FOREIGN KEY (salesperson_id) REFERENCES salesperson(salesperson_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Invoice table
CREATE TABLE invoice (
    invoice_id INTEGER PRIMARY KEY,
    car_VIN VARCHAR(17) NOT NULL,
    salesperson_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (car_VIN) REFERENCES car(car_VIN),
    FOREIGN KEY (salesperson_id) REFERENCES salesperson(salesperson_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Mechanic table
CREATE TABLE mechanic (
    mechanic_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(50),
    certification VARCHAR(100)
);

-- Service_Ticket Table
CREATE TABLE service_ticket (
    ticket_id INTEGER PRIMARY KEY,
    car_VIN VARCHAR(17) NOT NULL,
    customer_id INTEGER NOT NULL,
    service_date DATE,
    service_type VARCHAR(100),
    description TEXT,
    labor_cost DECIMAL(10, 2),
    parts_cost DECIMAL(10, 2),
    total_cost DECIMAL(10, 2),
    history TEXT,
    status VARCHAR(40),
    FOREIGN KEY (car_VIN) REFERENCES car(car_VIN),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Mechanic_Service_Ticket Table (junction table)
CREATE TABLE mechanic_service_ticket (
    mechanic_id INTEGER NOT NULL,
    ticket_id INTEGER NOT NULL,
    hours_worked DECIMAL(5, 2),
    work_notes TEXT,
    PRIMARY KEY (mechanic_id, ticket_id),
    FOREIGN KEY (mechanic_id) REFERENCES mechanic(mechanic_id),
    FOREIGN KEY (ticket_id) REFERENCES service_ticket(ticket_id)
);

-- Insert Salesperson data -
INSERT INTO salesperson (first_name, last_name, phone, email) VALUES
('John', 'Smith', '555-0101', 'john.smith@dealership.com'),
('Sarah', 'Johnson', '555-0102', 'sarah.johnson@dealership.com'),
('Michael', 'Williams', '555-0103', 'michael.williams@dealership.com'),
('Emily', 'Brown', '555-0104', 'emily.brown@dealership.com'),
('David', 'Davis', '555-0105', 'david.davis@dealership.com');

-- Insert Customer data -
INSERT INTO customer (first_name, last_name, phone, email, street, city, state, zip_code) VALUES
('Robert', 'Garcia', '555-1001', 'robert.garcia@email.com', '123 Oak Street', 'New York', 'NY', 10001),
('Jennifer', 'Martinez', '555-1002', 'jennifer.m@email.com', '456 Pine Avenue', 'Los Angeles', 'CA', 90001),
('William', 'Rodriguez', '555-1003', 'william.r@email.com', '789 Elm Road', 'Chicago', 'IL', 60601),
('Lisa', 'Lee', '555-1004', 'lisa.lee@email.com', '321 Maple Drive', 'Houston', 'TX', 77001),
('James', 'Taylor', '555-1005', 'james.taylor@email.com', '654 Birch Lane', 'Phoenix', 'AZ', 85001);

-- Insert Car data -
INSERT INTO car (car_VIN, salesperson_id, customer_id, make, model, year, cost, is_new) VALUES
('1HGCM82633A123456', 1, 1, 'Honda', 'Accord', 2023, 28500.00, True),
('2T1BURHE0JC047896', 2, 2, 'Toyota', 'Camry', 2022, 26000.00, True),
('3G1BF5SM8DS123456', 3, 3, 'Chevrolet', 'Malibu', 2021, 22000.00, True),
('4T1BF1FK5CU123456', 4, 4, 'Toyota', 'Corolla', 2020, 18500.00, False),
('5FNRL6H78LB123456', 5, 5, 'Honda', 'Odyssey', 2019, 24000.00, False);

-- Insert Invoice data -
INSERT INTO invoice (car_VIN, salesperson_id, customer_id, sale_date, total_amount) VALUES
('1HGCM82633A123456', 1, 1, '2024-01-15', 29500.00),
('2T1BURHE0JC047896', 2, 2, '2024-01-20', 27000.00),
('3G1BF5SM8DS123456', 3, 3, '2024-02-10', 23000.00),
('4T1BF1FK5CU123456', 4, 4, '2024-02-15', 19000.00),
('5FNRL6H78LB123456', 5, 5, '2024-03-05', 25000.00);

-- Insert Mechanic data -
INSERT INTO mechanic (first_name, last_name, specialization, certification) VALUES
('Thomas', 'Anderson', 'Engine Repair', 'ASE Certified'),
('Patricia', 'Thomas', 'Transmission', 'ASE Certified'),
('Christopher', 'Jackson', 'Electrical Systems', 'ASE Certified'),
('Mary', 'White', 'Brakes', 'ASE Certified'),
('Daniel', 'Harris', 'Suspension', 'ASE Certified');

-- Insert Service Ticket data -
INSERT INTO service_ticket (car_VIN, customer_id, service_date, service_type, description, labor_cost, parts_cost, total_cost, history, status) VALUES
('1HGCM82633A123456', 1, '2024-06-01', 'Oil Change', 'Regular oil change and filter replacement', 45.00, 35.00, 80.00, 'Oil drained, new filter installed, fresh oil added.', 'Complete'),
('2T1BURHE0JC047896', 2, '2024-06-05', 'Tire Rotation', 'Tire rotation and alignment check', 60.00, 0.00, 60.00, 'Tires rotated front-to-back.', 'Complete'),
('3G1BF5SM8DS123456', 3, '2024-06-10', 'Brake Inspection', 'Brake pad inspection and replacement', 120.00, 150.00, 270.00, 'Replaced pads and rotors. Test drive completed.', 'Complete'),
('4T1BF1FK5CU123456', 4, '2024-06-15', 'Battery Replacement', 'Battery replaced due to age', 50.00, 180.00, 230.00, 'New battery installed and terminals cleaned. Charging system checked OK.', 'Complete'),
('5FNRL6H78LB123456', 5, '2024-06-20', 'Air Filter Replacement', 'Engine air filter replacement', 30.00, 25.00, 55.00, 'Air filter housing opened, dirty filter removed, new filter installed. Quick visual inspection of engine bay.', 'Complete');

-- Insert Mechanic Service Ticket data -
INSERT INTO mechanic_service_ticket (mechanic_id, ticket_id, hours_worked, work_notes) VALUES
(1, 1, 0.5, 'Quick service, no issues found'),
(2, 2, 1.0, 'Alignment needed adjustment'),
(3, 3, 2.0, 'Front and rear brake pads replaced'),
(4, 4, 0.75, 'Battery installed, tested charging system'),
(5, 5, 0.5, 'Filter was very dirty, replaced with new one');
