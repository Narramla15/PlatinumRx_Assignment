CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- Sample Data
INSERT INTO users VALUES
('U1','John Doe','9999999999','john@mail.com','Hyderabad'),
('U2','Alice','8888888888','alice@mail.com','Mumbai');

INSERT INTO bookings VALUES
('B1','2021-11-10 10:00:00','101','U1'),
('B2','2021-10-15 11:00:00','102','U2'),
('B3','2021-11-20 09:00:00','103','U1');

INSERT INTO items VALUES
('I1','Tawa Paratha',18),
('I2','Mix Veg',89);

INSERT INTO booking_commercials VALUES
('C1','B1','BL1','2021-11-10 12:00:00','I1',5),
('C2','B1','BL1','2021-11-10 12:00:00','I2',2),
('C3','B2','BL2','2021-10-15 12:00:00','I2',20),
('C4','B3','BL3','2021-11-20 12:00:00','I1',50);