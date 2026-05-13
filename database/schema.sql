CREATE DATABASE IF NOT EXISTS srm_parking_db;
USE srm_parking_db;

DROP TABLE IF EXISTS parking_logs;
DROP TABLE IF EXISTS parking_passes;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS parking_slots;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    department VARCHAR(20) NOT NULL,
    year_of_study INT NOT NULL,
    CONSTRAINT chk_students_year CHECK (year_of_study BETWEEN 1 AND 5)
);

CREATE TABLE vehicles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    registration_plate VARCHAR(20) NOT NULL UNIQUE,
    vehicle_type VARCHAR(20) NOT NULL,
    model VARCHAR(60) NOT NULL,
    color VARCHAR(40) NOT NULL,
    student_id BIGINT NOT NULL,
    CONSTRAINT fk_vehicles_students
        FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE CASCADE
);

CREATE TABLE parking_slots (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    slot_code VARCHAR(20) NOT NULL UNIQUE,
    zone_name VARCHAR(80) NOT NULL,
    vehicle_type VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE'
);

CREATE TABLE parking_passes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id BIGINT NOT NULL,
    slot_id BIGINT NOT NULL,
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    CONSTRAINT fk_passes_vehicles
        FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_passes_slots
        FOREIGN KEY (slot_id) REFERENCES parking_slots(id),
    CONSTRAINT chk_pass_dates CHECK (valid_to >= valid_from)
);

CREATE TABLE parking_logs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id BIGINT NOT NULL,
    slot_id BIGINT NOT NULL,
    entry_time DATETIME NOT NULL,
    exit_time DATETIME NULL,
    CONSTRAINT fk_logs_vehicles
        FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_logs_slots
        FOREIGN KEY (slot_id) REFERENCES parking_slots(id)
);

CREATE INDEX idx_vehicles_student_id ON vehicles(student_id);
CREATE INDEX idx_passes_vehicle_status ON parking_passes(vehicle_id, status);
CREATE INDEX idx_slots_vehicle_status ON parking_slots(vehicle_type, status);
CREATE INDEX idx_logs_vehicle_exit ON parking_logs(vehicle_id, exit_time);
