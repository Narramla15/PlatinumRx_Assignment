INSERT INTO clinics VALUES
('C1','City Clinic','Hyderabad','Telangana','India'),
('C2','Metro Clinic','Mumbai','Maharashtra','India');

INSERT INTO customer VALUES
('U1','John','9999999999'),
('U2','Alice','8888888888'),
('U3','Bob','7777777777');

INSERT INTO clinic_sales VALUES
('O1','U1','C1',5000,'2021-01-15 10:00:00','Online'),
('O2','U2','C1',7000,'2021-02-10 11:00:00','Walk-in'),
('O3','U3','C2',9000,'2021-02-20 12:00:00','Online'),
('O4','U1','C2',4000,'2021-03-05 09:00:00','Walk-in');

INSERT INTO expenses VALUES
('E1','C1','Medicines',2000,'2021-01-20'),
('E2','C1','Salary',3000,'2021-02-20'),
('E3','C2','Rent',2500,'2021-02-25'),
('E4','C2','Salary',1500,'2021-03-25');