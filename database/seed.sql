USE srm_parking_db;

INSERT INTO students (registration_number, name, email, phone, department, year_of_study) VALUES
('RA2311003010001', 'Arjun Kumar', 'arjun.kumar@srmist.edu.in', '9876543210', 'CSE', 2),
('RA2311003010002', 'Meera Nair', 'meera.nair@srmist.edu.in', '9876543211', 'ECE', 3),
('RA2311003010003', 'Rahul Sharma', 'rahul.sharma@srmist.edu.in', '9876543212', 'IT', 1);

INSERT INTO vehicles (registration_plate, vehicle_type, model, color, student_id) VALUES
('TN09AB1234', 'TWO_WHEELER', 'Honda Activa', 'White', 1),
('TN10CD5678', 'TWO_WHEELER', 'Yamaha FZ', 'Black', 2),
('TN11EF9012', 'FOUR_WHEELER', 'Hyundai i20', 'Blue', 3);

INSERT INTO parking_slots (slot_code, zone_name, vehicle_type, status) VALUES
('A-TW-001', 'Main Gate Two Wheeler Zone', 'TWO_WHEELER', 'AVAILABLE'),
('A-TW-002', 'Main Gate Two Wheeler Zone', 'TWO_WHEELER', 'AVAILABLE'),
('B-FW-001', 'Academic Block Car Zone', 'FOUR_WHEELER', 'AVAILABLE'),
('B-FW-002', 'Academic Block Car Zone', 'FOUR_WHEELER', 'MAINTENANCE');
