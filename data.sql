/* ======================================================================
   data.sql  (extended)
   ----------------------------------------------------------------------
   Purpose:
     - Populate the "homeshares" schema with sample data
   Requirements:
     - Run schema.sql FIRST so all tables exist.
====================================================================== */

USE homeshares;

-- 1) LOCATION LOOKUPS
-- -------------------------------------------------------------

-- Countries (20 rows)
INSERT INTO countries (country_id, name, iso_code) VALUES
  (1,  'Germany',          'DE'),
  (2,  'France',           'FR'),
  (3,  'Spain',            'ES'),
  (4,  'Italy',            'IT'),
  (5,  'Netherlands',      'NL'),
  (6,  'Belgium',          'BE'),
  (7,  'Austria',          'AT'),
  (8,  'Switzerland',      'CH'),
  (9,  'Portugal',         'PT'),
  (10, 'Ireland',          'IE'),
  (11, 'Denmark',          'DK'),
  (12, 'Sweden',           'SE'),
  (13, 'Norway',           'NO'),
  (14, 'Finland',          'FI'),
  (15, 'Poland',           'PL'),
  (16, 'Czech Republic',   'CZ'),
  (17, 'Hungary',          'HU'),
  (18, 'Greece',           'GR'),
  (19, 'Croatia',          'HR'),
  (20, 'Bulgaria',         'BG');

-- Cities (20 rows)
INSERT INTO cities (city_id, name, country_id) VALUES
  (1,  'Berlin',       1),
  (2,  'Hamburg',      1),
  (3,  'Munich',       1),
  (4,  'Paris',        2),
  (5,  'Lyon',         2),
  (6,  'Madrid',       3),
  (7,  'Barcelona',    3),
  (8,  'Rome',         4),
  (9,  'Milan',        4),
  (10, 'Amsterdam',    5),
  (11, 'Rotterdam',    5),
  (12, 'Brussels',     6),
  (13, 'Vienna',       7),
  (14, 'Zurich',       8),
  (15, 'Porto',        9),
  (16, 'Lisbon',       9),
  (17, 'Dublin',       10),
  (18, 'Copenhagen',   11),
  (19, 'Stockholm',    12),
  (20, 'Oslo',         13);

-- 2) ROLES & STATIC LOOKUPS
-- -------------------------------------------------------------

-- Roles (small lookup)
INSERT INTO roles (role_id, role_name, description) VALUES
  (1, 'guest', 'Can book listings'),
  (2, 'host',  'Can create and manage listings'),
  (3, 'admin', 'Platform administrator');

-- Listing types (small lookup)
INSERT INTO listing_types (listing_type_id, name, description) VALUES
  (1, 'entire_place', 'Guest has the entire place'),
  (2, 'private_room', 'Guest has a private room'),
  (3, 'shared_room',  'Guest shares a room with others');

-- Amenities (20 rows)
INSERT INTO amenities (amenity_id, name, description) VALUES
  (1,  'WiFi',            'Wireless internet'),
  (2,  'Parking',         'Parking on premises'),
  (3,  'Washer',          'Washing machine'),
  (4,  'Kitchen',         'Fully equipped kitchen'),
  (5,  'Heating',         'Central heating'),
  (6,  'Aircon',          'Air conditioning'),
  (7,  'TV',              'Television'),
  (8,  'Dishwasher',      'Dishwasher in the kitchen'),
  (9,  'Elevator',        'Lift in the building'),
  (10, 'Balcony',         'Private balcony'),
  (11, 'Garden',          'Access to garden'),
  (12, 'Pool',            'Swimming pool'),
  (13, 'Fireplace',       'Indoor fireplace'),
  (14, 'Gym',             'Gym on site or nearby'),
  (15, 'Breakfast',       'Breakfast included'),
  (16, 'Laptop_friendly', 'Workspace for laptop'),
  (17, 'Crib',            'Baby crib available'),
  (18, 'Pet_friendly',    'Pets allowed'),
  (19, 'Sea_view',        'View to the sea'),
  (20, 'City_view',       'View over the city');

-- Payment methods (small lookup)
INSERT INTO payment_methods (payment_method_id, name, description) VALUES
  (1, 'card',          'Credit or debit card'),
  (2, 'paypal',        'PayPal account'),
  (3, 'bank_transfer', 'Bank transfer');

-- Availability statuses (small lookup)
INSERT INTO availability_statuses (status_id, name, description) VALUES
  (1, 'available', 'Listing can be booked'),
  (2, 'blocked',   'Listing is blocked by host'),
  (3, 'booked',    'Listing already booked');

-- Calendar dates (20 days)
INSERT INTO calendar_dates (date_id, date) VALUES
  (1,  '2025-05-01'),
  (2,  '2025-05-02'),
  (3,  '2025-05-03'),
  (4,  '2025-05-04'),
  (5,  '2025-05-05'),
  (6,  '2025-05-06'),
  (7,  '2025-05-07'),
  (8,  '2025-05-08'),
  (9,  '2025-05-09'),
  (10, '2025-05-10'),
  (11, '2025-05-11'),
  (12, '2025-05-12'),
  (13, '2025-05-13'),
  (14, '2025-05-14'),
  (15, '2025-05-15'),
  (16, '2025-05-16'),
  (17, '2025-05-17'),
  (18, '2025-05-18'),
  (19, '2025-05-19'),
  (20, '2025-05-20');

-- 3) USERS, GUESTS, HOSTS
-- -------------------------------------------------------------

-- Users (20 rows)
INSERT INTO users (user_id, email, password_hash, first_name, last_name,
                   country_id, created_at, status, referred_by_id)
VALUES
  (1,  'alice@example.com',   'hash1',  'Alice',   'Meyer',    1,  '2025-01-01 10:00:00', 'active', NULL),
  (2,  'bob@example.com',     'hash2',  'Bob',     'Schmidt',  1,  '2025-01-02 11:00:00', 'active', 1),
  (3,  'clara@example.com',   'hash3',  'Clara',   'Dubois',   2,  '2025-01-03 12:00:00', 'active', 1),
  (4,  'david@example.com',   'hash4',  'David',   'Rossi',    4,  '2025-01-04 13:00:00', 'active', 2),
  (5,  'elena@example.com',   'hash5',  'Elena',   'Garcia',   3,  '2025-01-05 14:00:00', 'active', 3),
  (6,  'felix@example.com',   'hash6',  'Felix',   'Weber',    1,  '2025-01-06 15:00:00', 'active', 2),
  (7,  'grace@example.com',   'hash7',  'Grace',   'Mueller',  1,  '2025-01-07 16:00:00', 'active', 1),
  (8,  'henry@example.com',   'hash8',  'Henry',   'Bauer',    1,  '2025-01-08 17:00:00', 'active', 2),
  (9,  'isabel@example.com',  'hash9',  'Isabel',  'Costa',    9,  '2025-01-09 09:00:00', 'active', 5),
  (10, 'john@example.com',    'hash10', 'John',    'Olsen',   10,  '2025-01-10 10:00:00', 'active', 5),
  (11, 'karen@example.com',   'hash11', 'Karen',   'Nilsson', 12,  '2025-01-11 11:00:00', 'active', 10),
  (12, 'liam@example.com',    'hash12', 'Liam',    'Larsen',  11,  '2025-01-12 12:00:00', 'active', 10),
  (13, 'maria@example.com',   'hash13', 'Maria',   'Novak',   15,  '2025-01-13 13:00:00', 'active', 3),
  (14, 'nico@example.com',    'hash14', 'Nico',    'Janssen', 5,   '2025-01-14 14:00:00', 'active', 1),
  (15, 'olga@example.com',    'hash15', 'Olga',    'Petrova', 16,  '2025-01-15 15:00:00', 'active', 13),
  (16, 'peter@example.com',   'hash16', 'Peter',   'Horvath', 17,  '2025-01-16 16:00:00', 'active', 13),
  (17, 'quinn@example.com',   'hash17', 'Quinn',   'Papas',   18,  '2025-01-17 17:00:00', 'active', 5),
  (18, 'rita@example.com',    'hash18', 'Rita',    'Ionescu', 19,  '2025-01-18 18:00:00', 'active', 15),
  (19, 'sara@example.com',    'hash19', 'Sara',    'Kovac',   20,  '2025-01-19 19:00:00', 'active', 18),
  (20, 'tom@example.com',     'hash20', 'Tom',     'Steiner', 7,   '2025-01-20 20:00:00', 'active', 2);

-- Guests (20 rows, each user is a guest)
INSERT INTO guests (guest_id, user_id) VALUES
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 4),
  (5, 5),
  (6, 6),
  (7, 7),
  (8, 8),
  (9, 9),
  (10, 10),
  (11, 11),
  (12, 12),
  (13, 13),
  (14, 14),
  (15, 15),
  (16, 16),
  (17, 17),
  (18, 18),
  (19, 19),
  (20, 20);

-- Hosts (10 hosts chosen from the 20 users)
INSERT INTO hosts (host_id, user_id) VALUES
  (1, 2),
  (2, 4),
  (3, 6),
  (4, 8),
  (5, 10),
  (6, 12),
  (7, 14),
  (8, 16),
  (9, 18),
  (10, 20);

-- 4) LISTINGS & ADDRESSES
-- -------------------------------------------------------------

-- Listings (20 rows)
INSERT INTO listings (listing_id, host_id, title, description, base_price,
                      max_guests, listing_type_id, created_at, status)
VALUES
  (1,  1, 'Cozy Studio Berlin',         'Small but cozy studio in Berlin.',                 70.00,  2, 1, '2025-02-01 10:00:00', 'active'),
  (2,  1, 'Modern Flat Hamburg',        'Modern flat near the river in Hamburg.',          110.00, 4, 1, '2025-02-02 10:00:00', 'active'),
  (3,  2, 'Sunny Apartment Munich',     'Sunny apartment close to city centre.',            95.00,  3, 1, '2025-02-03 10:00:00', 'active'),
  (4,  2, 'Room in Paris',              'Private room in a typical Paris apartment.',       85.00,  2, 2, '2025-02-04 10:00:00', 'active'),
  (5,  3, 'Lyon Loft',                  'Loft with skyline view in Lyon.',                 120.00, 3, 1, '2025-02-05 10:00:00', 'active'),
  (6,  3, 'Madrid City Room',           'Small room in central Madrid.',                    65.00,  1, 2, '2025-02-06 10:00:00', 'active'),
  (7,  4, 'Barcelona Beach Apartment',  'Apartment close to the beach in Barcelona.',      130.00, 3, 1, '2025-02-07 10:00:00', 'active'),
  (8,  4, 'Rome Terrace Flat',          'Flat with large terrace in Rome.',                140.00, 4, 1, '2025-02-08 10:00:00', 'active'),
  (9,  5, 'Milan Designer Studio',      'Designer studio in the fashion district.',        125.00, 2, 1, '2025-02-09 10:00:00', 'active'),
  (10, 5, 'Amsterdam Canal House Room', 'Room in a traditional canal house.',               90.00,  2, 2, '2025-02-10 10:00:00', 'active'),
  (11, 6, 'Rotterdam Harbor Loft',      'Loft with harbor view.',                          115.00, 3, 1, '2025-02-11 10:00:00', 'active'),
  (12, 6, 'Brussels Business Studio',   'Studio ideal for business trips.',                100.00, 2, 1, '2025-02-12 10:00:00', 'active'),
  (13, 7, 'Vienna Classic Apartment',   'Classic style apartment near the opera.',         150.00, 4, 1, '2025-02-13 10:00:00', 'active'),
  (14, 7, 'Zurich Lake View',           'Apartment with view of the lake.',                180.00, 3, 1, '2025-02-14 10:00:00', 'active'),
  (15, 8, 'Porto Riverside Flat',       'Flat near the river in Porto.',                   95.00,  3, 1, '2025-02-15 10:00:00', 'active'),
  (16, 8, 'Lisbon Old Town Room',       'Room in old town of Lisbon.',                     80.00,  2, 2, '2025-02-16 10:00:00', 'active'),
  (17, 9, 'Dublin City Apartment',      'Apartment in the heart of Dublin.',               110.00, 3, 1, '2025-02-17 10:00:00', 'active'),
  (18, 9, 'Copenhagen Cozy Room',       'Cozy room in Copenhagen.',                        90.00,  2, 2, '2025-02-18 10:00:00', 'active'),
  (19, 10,'Stockholm Family Flat',      'Flat suitable for families in Stockholm.',        140.00, 5, 1, '2025-02-19 10:00:00', 'active'),
  (20, 10,'Oslo Shared Room',           'Shared room in a large house in Oslo.',           60.00,  4, 3, '2025-02-20 10:00:00', 'active');

-- Listing addresses (20 rows, 1:1 with listings)
INSERT INTO listing_addresses (address_id, listing_id, street, postal_code, city_id)
VALUES
  (1,  1,  'Alexanderplatz 1',   '10178', 1),
  (2,  2,  'Elbchaussee 50',     '22763', 2),
  (3,  3,  'Sonnenstrasse 22',   '80331', 3),
  (4,  4,  'Rue de Rivoli 10',   '75001', 4),
  (5,  5,  'Rue de la Republique 5', '69001', 5),
  (6,  6,  'Gran Via 100',       '28013', 6),
  (7,  7,  'Carrer del Mar 5',   '08003', 7),
  (8,  8,  'Via del Corso 12',   '00186', 8),
  (9,  9,  'Via Montenapoleone 3','20121',9),
  (10, 10, 'Prinsengracht 120',  '1015',  10),
  (11, 11, 'Boerengat 7',        '3011',  11),
  (12, 12, 'Rue de la Loi 100',  '1040',  12),
  (13, 13, 'Opernring 8',        '1010',  13),
  (14, 14, 'Limmatquai 50',      '8001',  14),
  (15, 15, 'Rua das Flores 33',  '4050',  15),
  (16, 16, 'Rua Augusta 200',    '1100',  16),
  (17, 17, 'O Connell Street 5', '1',     17),
  (18, 18, 'Nyhavn 20',          '1051',  18),
  (19, 19, 'Gamla Stan 3',       '11129', 19),
  (20, 20, 'Karl Johans gate 10','0154',  20);

-- 5) LISTING AMENITIES (20 rows)
-- -------------------------------------------------------------
-- Two amenities per listing for listings 1..10 (20 rows total).

INSERT INTO listing_amenities (listing_id, amenity_id, extra_fee) VALUES
  (1,  1, NULL),  -- WiFi
  (1,  3, NULL),  -- Washer
  (2,  1, NULL),
  (2,  2, 5.00),  -- Parking with fee
  (3,  1, NULL),
  (3,  5, NULL),  -- Heating
  (4,  1, NULL),
  (4,  4, NULL),  -- Kitchen
  (5,  1, NULL),
  (5,  6, NULL),  -- Aircon
  (6,  1, NULL),
  (6,  2, NULL),
  (7,  1, NULL),
  (7,  4, NULL),
  (8,  1, NULL),
  (8,  5, NULL),
  (9,  1, NULL),
  (9,  7, NULL),  -- TV
  (10, 1, NULL),
  (10, 8, NULL);  -- Dishwasher

-- 6) PHOTOS (20 rows: one main photo per listing)
-- -------------------------------------------------------------

INSERT INTO photos (photo_id, listing_id, url, is_main, sort_order) VALUES
  (1,  1,  'https://example.com/listing1_photo1.jpg',  TRUE,  1),
  (2,  2,  'https://example.com/listing2_photo1.jpg',  TRUE,  1),
  (3,  3,  'https://example.com/listing3_photo1.jpg',  TRUE,  1),
  (4,  4,  'https://example.com/listing4_photo1.jpg',  TRUE,  1),
  (5,  5,  'https://example.com/listing5_photo1.jpg',  TRUE,  1),
  (6,  6,  'https://example.com/listing6_photo1.jpg',  TRUE,  1),
  (7,  7,  'https://example.com/listing7_photo1.jpg',  TRUE,  1),
  (8,  8,  'https://example.com/listing8_photo1.jpg',  TRUE,  1),
  (9,  9,  'https://example.com/listing9_photo1.jpg',  TRUE,  1),
  (10, 10, 'https://example.com/listing10_photo1.jpg', TRUE,  1),
  (11, 11, 'https://example.com/listing11_photo1.jpg', TRUE,  1),
  (12, 12, 'https://example.com/listing12_photo1.jpg', TRUE,  1),
  (13, 13, 'https://example.com/listing13_photo1.jpg', TRUE,  1),
  (14, 14, 'https://example.com/listing14_photo1.jpg', TRUE,  1),
  (15, 15, 'https://example.com/listing15_photo1.jpg', TRUE,  1),
  (16, 16, 'https://example.com/listing16_photo1.jpg', TRUE,  1),
  (17, 17, 'https://example.com/listing17_photo1.jpg', TRUE,  1),
  (18, 18, 'https://example.com/listing18_photo1.jpg', TRUE,  1),
  (19, 19, 'https://example.com/listing19_photo1.jpg', TRUE,  1),
  (20, 20, 'https://example.com/listing20_photo1.jpg', TRUE,  1);

-- 7) BOOKINGS (20 rows)
-- -------------------------------------------------------------

INSERT INTO bookings (booking_id, guest_id, listing_id, check_in_date, check_out_date,
                      number_of_guests, total_price, current_status, created_at)
VALUES
  (1,  1,  1,  '2025-05-01', '2025-05-03', 2, 140.00, 'confirmed', '2025-03-01 09:00:00'),
  (2,  2,  2,  '2025-05-02', '2025-05-04', 2, 220.00, 'requested', '2025-03-02 09:00:00'),
  (3,  3,  3,  '2025-05-03', '2025-05-05', 3, 190.00, 'completed', '2025-03-03 09:00:00'),
  (4,  4,  4,  '2025-05-04', '2025-05-06', 1, 170.00, 'cancelled', '2025-03-04 09:00:00'),
  (5,  5,  5,  '2025-05-05', '2025-05-07', 2, 240.00, 'confirmed', '2025-03-05 09:00:00'),
  (6,  6,  6,  '2025-05-06', '2025-05-08', 1, 130.00, 'confirmed', '2025-03-06 09:00:00'),
  (7,  7,  7,  '2025-05-07', '2025-05-09', 3, 260.00, 'requested', '2025-03-07 09:00:00'),
  (8,  8,  8,  '2025-05-08', '2025-05-10', 4, 280.00, 'completed', '2025-03-08 09:00:00'),
  (9,  9,  9,  '2025-05-09', '2025-05-11', 2, 250.00, 'confirmed', '2025-03-09 09:00:00'),
  (10, 10, 10, '2025-05-10', '2025-05-12', 1, 180.00, 'requested', '2025-03-10 09:00:00'),
  (11, 11, 11, '2025-05-11', '2025-05-13', 2, 230.00, 'confirmed', '2025-03-11 09:00:00'),
  (12, 12, 12, '2025-05-12', '2025-05-14', 2, 210.00, 'completed', '2025-03-12 09:00:00'),
  (13, 13, 13, '2025-05-13', '2025-05-15', 4, 300.00, 'confirmed', '2025-03-13 09:00:00'),
  (14, 14, 14, '2025-05-14', '2025-05-16', 3, 360.00, 'cancelled', '2025-03-14 09:00:00'),
  (15, 15, 15, '2025-05-15', '2025-05-17', 2, 190.00, 'confirmed', '2025-03-15 09:00:00'),
  (16, 16, 16, '2025-05-16', '2025-05-18', 2, 160.00, 'requested', '2025-03-16 09:00:00'),
  (17, 17, 17, '2025-05-17', '2025-05-19', 3, 320.00, 'completed', '2025-03-17 09:00:00'),
  (18, 18, 18, '2025-05-18', '2025-05-20', 2, 180.00, 'confirmed', '2025-03-18 09:00:00'),
  (19, 19, 19, '2025-05-02', '2025-05-04', 4, 280.00, 'requested', '2025-03-19 09:00:00'),
  (20, 20, 20, '2025-05-03', '2025-05-05', 3, 120.00, 'confirmed', '2025-03-20 09:00:00');

-- 8) BOOKING STATUS HISTORY (≥ 20 rows; here 20 exactly)
-- -------------------------------------------------------------

INSERT INTO booking_status_history (status_history_id, booking_id, old_status, new_status, changed_at) VALUES
  (1,  1,  'requested', 'confirmed', '2025-03-01 10:00:00'),
  (2,  2,  'requested', 'requested', '2025-03-02 10:00:00'),
  (3,  3,  'confirmed', 'completed', '2025-05-05 12:00:00'),
  (4,  4,  'requested', 'confirmed', '2025-03-04 10:30:00'),
  (5,  4,  'confirmed', 'cancelled', '2025-03-06 10:30:00'),
  (6,  5,  'requested', 'confirmed', '2025-03-05 11:00:00'),
  (7,  6,  'requested', 'confirmed', '2025-03-06 11:00:00'),
  (8,  7,  'requested', 'requested', '2025-03-07 11:00:00'),
  (9,  8,  'confirmed', 'completed', '2025-05-10 12:00:00'),
  (10, 9,  'requested', 'confirmed', '2025-03-09 11:00:00'),
  (11, 10, 'requested', 'requested', '2025-03-10 11:00:00'),
  (12, 11, 'requested', 'confirmed', '2025-03-11 11:00:00'),
  (13, 12, 'confirmed', 'completed', '2025-05-14 12:00:00'),
  (14, 13, 'requested', 'confirmed', '2025-03-13 11:00:00'),
  (15, 14, 'requested', 'confirmed', '2025-03-14 11:00:00'),
  (16, 14, 'confirmed', 'cancelled', '2025-03-16 11:00:00'),
  (17, 15, 'requested', 'confirmed', '2025-03-15 11:00:00'),
  (18, 16, 'requested', 'requested', '2025-03-16 11:00:00'),
  (19, 17, 'confirmed', 'completed', '2025-05-19 12:00:00'),
  (20, 18, 'requested', 'confirmed', '2025-03-18 11:00:00');

-- 9) PAYMENTS (20 rows)
-- -------------------------------------------------------------

INSERT INTO payments (payment_id, booking_id, payment_method_id, amount, currency,
                      payment_date, status)
VALUES
  (1,  1,  1, 140.00, 'EUR', '2025-03-01 11:00:00', 'paid'),
  (2,  3,  2, 190.00, 'EUR', '2025-03-03 11:30:00', 'paid'),
  (3,  5,  1, 240.00, 'EUR', '2025-03-05 11:30:00', 'paid'),
  (4,  6,  1, 130.00, 'EUR', '2025-03-06 11:30:00', 'paid'),
  (5,  8,  2, 280.00, 'EUR', '2025-03-08 12:00:00', 'paid'),
  (6,  9,  3, 250.00, 'EUR', '2025-03-09 12:00:00', 'pending'),
  (7,  11, 1, 230.00, 'EUR', '2025-03-11 12:00:00', 'paid'),
  (8,  12, 2, 210.00, 'EUR', '2025-03-12 12:00:00', 'paid'),
  (9,  13, 1, 300.00, 'EUR', '2025-03-13 12:00:00', 'paid'),
  (10, 14, 1, 360.00, 'EUR', '2025-03-14 12:00:00', 'refunded'),
  (11, 15, 2, 190.00, 'EUR', '2025-03-15 12:00:00', 'paid'),
  (12, 16, 3, 160.00, 'EUR', '2025-03-16 12:00:00', 'pending'),
  (13, 17, 1, 320.00, 'EUR', '2025-03-17 12:00:00', 'paid'),
  (14, 18, 2, 180.00, 'EUR', '2025-03-18 12:00:00', 'paid'),
  (15, 2,  1, 220.00, 'EUR', '2025-03-02 12:00:00', 'pending'),
  (16, 4,  1, 170.00, 'EUR', '2025-03-04 12:00:00', 'refunded'),
  (17, 7,  3, 260.00, 'EUR', '2025-03-07 12:00:00', 'pending'),
  (18, 10, 2, 180.00, 'EUR', '2025-03-10 12:00:00', 'pending'),
  (19, 19, 1, 280.00, 'EUR', '2025-03-19 12:00:00', 'pending'),
  (20, 20, 2, 120.00, 'EUR', '2025-03-20 12:00:00', 'paid');

-- 10) LISTING AVAILABILITY (20 rows)
-- -------------------------------------------------------------
-- For a few listings across different days.

INSERT INTO listing_availability (availability_id, listing_id, date_id, status_id) VALUES
  (1,  1,  1, 3),  -- listing 1 booked on 2025-05-01
  (2,  1,  2, 3),
  (3,  1,  3, 1),
  (4,  1,  4, 1),
  (5,  2,  2, 3),
  (6,  2,  3, 3),
  (7,  2,  4, 1),
  (8,  2,  5, 1),
  (9,  3,  3, 3),
  (10, 3,  4, 1),
  (11, 3,  5, 1),
  (12, 4,  4, 3),
  (13, 4,  5, 3),
  (14, 4,  6, 1),
  (15, 5,  5, 1),
  (16, 5,  6, 2),
  (17, 5,  7, 1),
  (18, 6,  6, 1),
  (19, 6,  7, 1),
  (20, 6,  8, 2);

-- 11) USER ROLE ASSIGNMENTS (20 rows, ternary user+role+listing)
-- -------------------------------------------------------------

INSERT INTO user_role_assignments (assignment_id, user_id, role_id, listing_id, valid_from, valid_to) VALUES
  (1,  2,  2,  1,  '2025-01-01', NULL), -- Bob host listing 1
  (2,  2,  2,  2,  '2025-01-01', NULL), -- Bob host listing 2
  (3,  4,  2,  3,  '2025-01-01', NULL), -- David host listing 3
  (4,  4,  2,  4,  '2025-01-01', NULL),
  (5,  6,  2,  5,  '2025-01-01', NULL),
  (6,  6,  2,  6,  '2025-01-01', NULL),
  (7,  8,  2,  7,  '2025-01-01', NULL),
  (8,  8,  2,  8,  '2025-01-01', NULL),
  (9,  10, 2,  9,  '2025-01-01', NULL),
  (10, 10, 2, 10,  '2025-01-01', NULL),
  (11, 12, 2, 11,  '2025-01-01', NULL),
  (12, 14, 2, 13,  '2025-01-01', NULL),
  (13, 16, 2, 15,  '2025-01-01', NULL),
  (14, 18, 2, 17,  '2025-01-01', NULL),
  (15, 20, 2, 19,  '2025-01-01', NULL),
  (16, 1,  1, NULL,'2025-01-01', NULL), -- Alice guest (global)
  (17, 3,  1, NULL,'2025-01-01', NULL), -- Clara guest (global)
  (18, 5,  1, NULL,'2025-01-01', NULL), -- Elena guest (global)
  (19, 15, 3, NULL,'2025-01-01', NULL), -- Olga admin
  (20, 19, 3, NULL,'2025-01-01', NULL); -- Sara admin

/* ======================================================================
   END OF data.sql (extended)
====================================================================== */
