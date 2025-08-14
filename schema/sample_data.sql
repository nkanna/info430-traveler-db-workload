INSERT INTO traveler (traveler_name) VALUES
('Kim Nguyen'), ('John Doe'), ('Jane Smith');

INSERT INTO accommodation (accommodation_type, accommodation_cost) VALUES
('Hotel', 500), ('Hostel', 120), ('Apartment', 350);

INSERT INTO transportation (transportation_cost) VALUES
(300), (150), (220);

INSERT INTO trip (traveler_id) VALUES
(1), (2), (3);

INSERT INTO trip_plan (trip_id, accommodation_id, transportation_id, destination) VALUES
(1, 1, 1, 'Chicago'),
(2, 3, 2, 'New York'),
(3, 2, 3, 'Seattle'),
(1, 3, 2, 'Chicago');
