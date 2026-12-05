
-- =========================================
-- WOMEN SAFETY ROUTE FINDER DATABASE
-- =========================================

CREATE DATABASE women_safety_db;

USE women_safety_db;


-- =========================================
-- 1. USERS TABLE
-- =========================================

CREATE TABLE users (

    user_id INT AUTO_INCREMENT PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    phone VARCHAR(20),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);


-- =========================================
-- 2. LOCATIONS TABLE
-- =========================================

CREATE TABLE locations (

    location_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    location_name VARCHAR(200) NOT NULL,

    latitude DECIMAL(10,7) NOT NULL,

    longitude DECIMAL(10,7) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);


-- =========================================
-- 3. ROUTES TABLE
-- =========================================

CREATE TABLE routes (

    route_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    start_location_id INT NOT NULL,

    destination_id INT NOT NULL,

    distance_km DECIMAL(10,2),

    travel_time INT,

    safety_status VARCHAR(50),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (start_location_id)
        REFERENCES locations(location_id),

    FOREIGN KEY (destination_id)
        REFERENCES locations(location_id)

);


-- =========================================
-- 4. POLICE STATIONS TABLE
-- =========================================

CREATE TABLE police_stations (

    station_id INT AUTO_INCREMENT PRIMARY KEY,

    station_name VARCHAR(200) NOT NULL,

    address VARCHAR(300),

    latitude DECIMAL(10,7) NOT NULL,

    longitude DECIMAL(10,7) NOT NULL,

    contact_number VARCHAR(20)

);


-- =========================================
-- 5. HOSPITALS TABLE
-- =========================================

CREATE TABLE hospitals (

    hospital_id INT AUTO_INCREMENT PRIMARY KEY,

    hospital_name VARCHAR(200) NOT NULL,

    address VARCHAR(300),

    latitude DECIMAL(10,7) NOT NULL,

    longitude DECIMAL(10,7) NOT NULL,

    contact_number VARCHAR(20)

);


-- =========================================
-- 6. UNSAFE AREAS TABLE
-- =========================================

CREATE TABLE unsafe_areas (

    area_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NULL,

    area_name VARCHAR(200) NOT NULL,

    latitude DECIMAL(10,7) NOT NULL,

    longitude DECIMAL(10,7) NOT NULL,

    description TEXT,

    severity ENUM(
        'Low',
        'Medium',
        'High'
    ) DEFAULT 'Medium',

    verification_status ENUM(
        'Pending',
        'Verified',
        'Rejected'
    ) DEFAULT 'Pending',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL

);


-- =========================================
-- DATABASE CREATED
-- =========================================

SHOW TABLES;
