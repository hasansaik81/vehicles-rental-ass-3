CREATE TABLE users (
    user_id SERIAL PRIMARY KEY ,
    name VARCHAR(100) NOT NUL,
    email VARCHAR(150) UNIQUE NOT NUL,
    phone VARCHAR(20),
    role VARCHAR(20) CHECK (role IN ('Admin','Customer'))

);

-- VEHICLES TABLE 
CREATE TABLE vehicles (
    vehicle_id SERIAL PRIMARY KEY,
    name VARCHAR(100) CHECK (type IN ('car','bike','truck')),
    model VARCHAR(20),
    registration_number VARCHAR(50) UNIQUE NOT NUL,
    rental_price INT NOT NUL,
    status VARCHAR(20) CHECK (status IN ('available','rented','maintenace'))
);


-- BOOKINGS TABLE 
CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    vehicle_id INT REFERENCES vehicles(vehicle_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) CHECK (
        status IN ('pending','confirmed','completed','cancelled')
    ),
    total_const INT
);