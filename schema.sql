/* ======================================================================
   schema.sql
   ----------------------------------------------------------------------
   Purpose:
     - Create the "homeshares" database
     - Define all tables with primary keys, foreign keys and constraints
   Target:
     - MySQL (works on MariaDB too)
   Usage:
     - Run this file ONCE before data.sql and test_queries.sql
====================================================================== */

-- 0) CREATE AND SELECT DATABASE
-- -------------------------------------------------------------
-- Creates the database if it does not already exist and switches
-- to it so all tables are created in the correct schema.

CREATE DATABASE IF NOT EXISTS homeshares
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE homeshares;

-- 1) LOCATION TABLES: countries, cities
-- -------------------------------------------------------------

/* Countries
   - Stores countries for users and listings.
*/
CREATE TABLE countries (
    country_id   INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL UNIQUE,
    iso_code     CHAR(2) UNIQUE
);

/* Cities
   - Each city belongs to exactly one country.
*/
CREATE TABLE cities (
    city_id     INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    country_id  INT NOT NULL,
    CONSTRAINT fk_cities_country
      FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

-- 2) USER & ROLE TABLES
-- -------------------------------------------------------------

/* Users
   - Generic user account information.
   - A user can later be a guest and/or host.
*/
CREATE TABLE users (
    user_id        INT AUTO_INCREMENT PRIMARY KEY,
    email          VARCHAR(255) NOT NULL UNIQUE,
    password_hash  VARCHAR(255) NOT NULL,
    first_name     VARCHAR(100) NOT NULL,
    last_name      VARCHAR(100) NOT NULL,
    country_id     INT NULL,
    created_at     DATETIME NOT NULL,
    status         ENUM('active','blocked') NOT NULL DEFAULT 'active',
    -- Recursive relationship: who referred this user (optional)
    referred_by_id INT NULL,
    CONSTRAINT fk_users_country
      FOREIGN KEY (country_id) REFERENCES countries(country_id),
    CONSTRAINT fk_users_referred_by
      FOREIGN KEY (referred_by_id) REFERENCES users(user_id)
);

/* Roles
   - High-level roles: guest, host, admin.
*/
CREATE TABLE roles (
    role_id     INT AUTO_INCREMENT PRIMARY KEY,
    role_name   VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
);

/* Guests
   - Specialisation of User as a guest.
   - 1:1 relationship with users (unique constraint).
*/
CREATE TABLE guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id  INT NOT NULL UNIQUE,
    CONSTRAINT fk_guests_user
      FOREIGN KEY (user_id) REFERENCES users(user_id)
);

/* Hosts
   - Specialisation of User as a host.
   - 1:1 relationship with users (unique constraint).
*/
CREATE TABLE hosts (
    host_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    CONSTRAINT fk_hosts_user
      FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3) LISTING & ADDRESS TABLES
-- -------------------------------------------------------------

/* Listing types
   - Lookup for entire_place, private_room, etc.
*/
CREATE TABLE listing_types (
    listing_type_id INT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(100) NOT NULL UNIQUE,
    description     VARCHAR(255)
);

/* Listings
   - Main entity for properties that can be booked.
*/
CREATE TABLE listings (
    listing_id      INT AUTO_INCREMENT PRIMARY KEY,
    host_id         INT NOT NULL,
    title           VARCHAR(255) NOT NULL,
    description     TEXT NOT NULL,
    base_price      DECIMAL(10,2) NOT NULL,
    max_guests      INT NOT NULL,
    listing_type_id INT NOT NULL,
    created_at      DATETIME NOT NULL,
    status          ENUM('draft','active','inactive') NOT NULL DEFAULT 'draft',
    CONSTRAINT fk_listings_host
      FOREIGN KEY (host_id) REFERENCES hosts(host_id),
    CONSTRAINT fk_listings_type
      FOREIGN KEY (listing_type_id) REFERENCES listing_types(listing_type_id)
);

/* Listing addresses
   - 1:1 relationship with listings via UNIQUE(listing_id).
*/
CREATE TABLE listing_addresses (
    address_id   INT AUTO_INCREMENT PRIMARY KEY,
    listing_id   INT NOT NULL UNIQUE,
    street       VARCHAR(255) NOT NULL,
    postal_code  VARCHAR(20) NOT NULL,
    city_id      INT NOT NULL,
    CONSTRAINT fk_addresses_listing
      FOREIGN KEY (listing_id) REFERENCES listings(listing_id),
    CONSTRAINT fk_addresses_city
      FOREIGN KEY (city_id) REFERENCES cities(city_id)
);

-- 4) AMENITIES & PHOTOS
-- -------------------------------------------------------------

/* Amenities
   - Lookup for WiFi, parking, etc.
*/
CREATE TABLE amenities (
    amenity_id  INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);

/* Listing amenities
   - Bridge table for many-to-many relationship:
     one listing can have many amenities,
     one amenity can be used by many listings.
*/
CREATE TABLE listing_amenities (
    listing_id  INT NOT NULL,
    amenity_id  INT NOT NULL,
    extra_fee   DECIMAL(10,2),
    PRIMARY KEY (listing_id, amenity_id),
    CONSTRAINT fk_la_listing
      FOREIGN KEY (listing_id) REFERENCES listings(listing_id),
    CONSTRAINT fk_la_amenity
      FOREIGN KEY (amenity_id) REFERENCES amenities(amenity_id)
);

/* Photos
   - Multiple photos per listing.
*/
CREATE TABLE photos (
    photo_id    INT AUTO_INCREMENT PRIMARY KEY,
    listing_id  INT NOT NULL,
    url         VARCHAR(255) NOT NULL,
    is_main     BOOLEAN NOT NULL DEFAULT FALSE,
    sort_order  INT,
    CONSTRAINT fk_photos_listing
      FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
);

-- 5) BOOKINGS & PAYMENTS
-- -------------------------------------------------------------

/* Bookings
   - A guest books a listing for a specific date range.
*/
CREATE TABLE bookings (
    booking_id       INT AUTO_INCREMENT PRIMARY KEY,
    guest_id         INT NOT NULL,
    listing_id       INT NOT NULL,
    check_in_date    DATE NOT NULL,
    check_out_date   DATE NOT NULL,
    number_of_guests INT NOT NULL,
    total_price      DECIMAL(10,2) NOT NULL,
    current_status   ENUM('requested','confirmed','cancelled','completed')
                     NOT NULL DEFAULT 'requested',
    created_at       DATETIME NOT NULL,
    CONSTRAINT fk_bookings_guest
      FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    CONSTRAINT fk_bookings_listing
      FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
);

/* Booking status history
   - Tracks how the status of a booking changes over time.
*/
CREATE TABLE booking_status_history (
    status_history_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id        INT NOT NULL,
    old_status        ENUM('requested','confirmed','cancelled','completed'),
    new_status        ENUM('requested','confirmed','cancelled','completed') NOT NULL,
    changed_at        DATETIME NOT NULL,
    CONSTRAINT fk_bsh_booking
      FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

/* Payment methods
   - Lookup for card, PayPal, bank_transfer, etc.
*/
CREATE TABLE payment_methods (
    payment_method_id INT AUTO_INCREMENT PRIMARY KEY,
    name              VARCHAR(50) NOT NULL UNIQUE,
    description       VARCHAR(255)
);

/* Payments
   - Payments made for bookings.
*/
CREATE TABLE payments (
    payment_id        INT AUTO_INCREMENT PRIMARY KEY,
    booking_id        INT NOT NULL,
    payment_method_id INT NOT NULL,
    amount            DECIMAL(10,2) NOT NULL,
    currency          CHAR(3) NOT NULL,
    payment_date      DATETIME NOT NULL,
    status            ENUM('pending','paid','refunded') NOT NULL DEFAULT 'pending',
    CONSTRAINT fk_payments_booking
      FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    CONSTRAINT fk_payments_method
      FOREIGN KEY (payment_method_id) REFERENCES payment_methods(payment_method_id)
);

-- 6) AVAILABILITY TABLES
-- -------------------------------------------------------------

/* Calendar dates
   - Simple table of dates for availability planning.
*/
CREATE TABLE calendar_dates (
    date_id INT AUTO_INCREMENT PRIMARY KEY,
    date    DATE NOT NULL UNIQUE
);

/* Availability statuses
   - Lookup for available, blocked, booked.
*/
CREATE TABLE availability_statuses (
    status_id   INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
);

/* Listing availability
   - Ternary relationship:
     listing + date + availability_status
   - UNIQUE(listing_id, date_id) ensures one status per listing per day.
*/
CREATE TABLE listing_availability (
    availability_id INT AUTO_INCREMENT PRIMARY KEY,
    listing_id      INT NOT NULL,
    date_id         INT NOT NULL,
    status_id       INT NOT NULL,
    CONSTRAINT fk_la2_listing
      FOREIGN KEY (listing_id) REFERENCES listings(listing_id),
    CONSTRAINT fk_la2_date
      FOREIGN KEY (date_id) REFERENCES calendar_dates(date_id),
    CONSTRAINT fk_la2_status
      FOREIGN KEY (status_id) REFERENCES availability_statuses(status_id),
    CONSTRAINT uq_listing_date UNIQUE (listing_id, date_id)
);

-- 7) USER ROLE ASSIGNMENTS (TERNARY: USER–ROLE–LISTING)
-- -------------------------------------------------------------

/* User role assignments
   - Ternary relationship between users, roles and listings.
   - Allows roles that are global (listing_id IS NULL) and roles
     that relate to a specific listing (e.g. co-host).
*/
CREATE TABLE user_role_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT NOT NULL,
    role_id       INT NOT NULL,
    listing_id    INT NULL,        -- NULL for global roles (e.g. admin)
    valid_from    DATE,
    valid_to      DATE,
    CONSTRAINT fk_ura_user
      FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_ura_role
      FOREIGN KEY (role_id) REFERENCES roles(role_id),
    CONSTRAINT fk_ura_listing
      FOREIGN KEY (listing_id) REFERENCES listings(listing_id)
);

/* ======================================================================
   END OF schema.sql
====================================================================== */
