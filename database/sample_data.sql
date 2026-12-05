
USE women_safety_db;


-- SAMPLE POLICE STATIONS

INSERT INTO police_stations
(station_name, address, latitude, longitude, contact_number)
VALUES

('Police Station Sample 1',
 'Sample Address 1, Bengaluru',
 12.9716000, 77.5946000, '0000000000'),

('Police Station Sample 2',
 'Sample Address 2, Bengaluru',
 12.9750000, 77.6000000, '0000000000');


-- SAMPLE HOSPITALS

INSERT INTO hospitals
(hospital_name, address, latitude, longitude, contact_number)
VALUES

('Hospital Sample 1',
 'Sample Address 1, Bengaluru',
 12.9698000, 77.6000000, '0000000000'),

('Hospital Sample 2',
 'Sample Address 2, Bengaluru',
 12.9800000, 77.5900000, '0000000000');


-- SAMPLE UNSAFE AREA REPORTS

INSERT INTO unsafe_areas
(area_name, latitude, longitude, description, severity,
 verification_status)
VALUES

('Sample Poor Lighting Area',
 12.9730000, 77.5960000,
 'Illustrative report of poor street lighting',
 'Medium', 'Pending'),

('Sample Isolated Road',
 12.9780000, 77.6020000,
 'Illustrative report of an isolated road',
 'High', 'Pending');


-- VIEW SAMPLE DATA

SELECT * FROM police_stations;

SELECT * FROM hospitals;

SELECT * FROM unsafe_areas;
