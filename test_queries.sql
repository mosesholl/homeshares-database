/* ======================================================================
   test_queries.sql
   ----------------------------------------------------------------------
   Purpose:
     - Provide at least one test query for each entity/table from the
       homeshares ER model (20 entities -> 20 test cases).
     - Each query demonstrates that the table contains data and that
       relationships (foreign keys) work as expected.
====================================================================== */

USE homeshares;

-- =====================================================================
-- 1) COUNTRIES
--    Test: list all countries with number of cities per country
-- =====================================================================
SELECT
    co.country_id,
    co.name        AS country_name,
    co.iso_code,
    COUNT(ci.city_id) AS city_count
FROM countries co
LEFT JOIN cities ci ON ci.country_id = co.country_id
GROUP BY co.country_id, co.name, co.iso_code
ORDER BY co.country_id;

-- =====================================================================
-- 2) CITIES
--    Test: list cities with their country names
-- =====================================================================
SELECT
    ci.city_id,
    ci.name       AS city_name,
    co.name       AS country_name
FROM cities ci
JOIN countries co ON co.country_id = ci.country_id
ORDER BY co.name, ci.name;

-- =====================================================================
-- 3) USERS
--    Test: show users with their country and (optional) referrer
-- =====================================================================
SELECT
    u.user_id,
    u.email,
    u.first_name,
    u.last_name,
    co.name                    AS country_name,
    ref.email                  AS referred_by_email
FROM users u
LEFT JOIN countries co ON co.country_id = u.country_id
LEFT JOIN users ref    ON ref.user_id   = u.referred_by_id
ORDER BY u.user_id;

-- =====================================================================
-- 4) ROLES
--    Test: list all roles
-- =====================================================================
SELECT
    r.role_id,
    r.role_name,
    r.description
FROM roles r
ORDER BY r.role_id;

-- =====================================================================
-- 5) GUESTS
--    Test: list guests with their linked user data
-- =====================================================================
SELECT
    g.guest_id,
    u.user_id,
    u.email,
    u.first_name,
    u.last_name
FROM guests g
JOIN users u ON u.user_id = g.user_id
ORDER BY g.guest_id;

-- =====================================================================
-- 6) HOSTS
--    Test: list hosts with their linked user data
-- =====================================================================
SELECT
    h.host_id,
    u.user_id,
    u.email,
    u.first_name,
    u.last_name
FROM hosts h
JOIN users u ON u.user_id = h.user_id
ORDER BY h.host_id;

-- =====================================================================
-- 7) LISTING_TYPES
--    Test: show listing types and how many listings use each type
-- =====================================================================
SELECT
    lt.listing_type_id,
    lt.name          AS listing_type_name,
    lt.description,
    COUNT(l.listing_id) AS listing_count
FROM listing_types lt
LEFT JOIN listings l ON l.listing_type_id = lt.listing_type_id
GROUP BY lt.listing_type_id, lt.name, lt.description
ORDER BY lt.listing_type_id;

-- =====================================================================
-- 8) LISTINGS
--    Test: list listings with host name and listing type
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    l.base_price,
    l.max_guests,
    lt.name           AS listing_type,
    u.first_name      AS host_first_name,
    u.last_name       AS host_last_name
FROM listings l
JOIN listing_types lt ON lt.listing_type_id = l.listing_type_id
JOIN hosts        h  ON h.host_id          = l.host_id
JOIN users        u  ON u.user_id          = h.user_id
ORDER BY l.listing_id;

-- =====================================================================
-- 9) LISTING_ADDRESSES
--    Test: show listing addresses with city and country
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    la.street,
    la.postal_code,
    ci.name AS city_name,
    co.name AS country_name
FROM listing_addresses la
JOIN listings l  ON l.listing_id  = la.listing_id
JOIN cities   ci ON ci.city_id    = la.city_id
JOIN countries co ON co.country_id = ci.country_id
ORDER BY l.listing_id;

-- =====================================================================
-- 10) AMENITIES
--     Test: list amenities and number of listings using each amenity
-- =====================================================================
SELECT
    a.amenity_id,
    a.name                AS amenity_name,
    a.description,
    COUNT(la.listing_id)  AS listing_count
FROM amenities a
LEFT JOIN listing_amenities la ON la.amenity_id = a.amenity_id
GROUP BY a.amenity_id, a.name, a.description
ORDER BY a.amenity_id;

-- =====================================================================
-- 11) LISTING_AMENITIES
--     Test: show all amenities assigned to each listing
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    a.name       AS amenity_name,
    la.extra_fee
FROM listing_amenities la
JOIN listings  l ON l.listing_id  = la.listing_id
JOIN amenities a ON a.amenity_id  = la.amenity_id
ORDER BY l.listing_id, a.name;

-- =====================================================================
-- 12) PHOTOS
--     Test: show photos per listing (main photo first)
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    p.photo_id,
    p.url,
    p.is_main,
    p.sort_order
FROM photos p
JOIN listings l ON l.listing_id = p.listing_id
ORDER BY l.listing_id, p.is_main DESC, p.sort_order;

-- =====================================================================
-- 13) BOOKINGS
--     Test: list bookings with guest and listing details
-- =====================================================================
SELECT
    b.booking_id,
    u.first_name   AS guest_first_name,
    u.last_name    AS guest_last_name,
    l.title        AS listing_title,
    b.check_in_date,
    b.check_out_date,
    b.number_of_guests,
    b.total_price,
    b.current_status
FROM bookings b
JOIN guests  g ON g.guest_id = b.guest_id
JOIN users   u ON u.user_id  = g.user_id
JOIN listings l ON l.listing_id = b.listing_id
ORDER BY b.booking_id;

-- =====================================================================
-- 14) BOOKING_STATUS_HISTORY
--     Test: show status history for each booking
-- =====================================================================
SELECT
    bsh.status_history_id,
    bsh.booking_id,
    bsh.old_status,
    bsh.new_status,
    bsh.changed_at
FROM booking_status_history bsh
ORDER BY bsh.booking_id, bsh.changed_at;

-- =====================================================================
-- 15) PAYMENT_METHODS
--     Test: list payment methods and how many payments use each
-- =====================================================================
SELECT
    pm.payment_method_id,
    pm.name         AS payment_method_name,
    pm.description,
    COUNT(p.payment_id) AS payment_count
FROM payment_methods pm
LEFT JOIN payments p ON p.payment_method_id = pm.payment_method_id
GROUP BY pm.payment_method_id, pm.name, pm.description
ORDER BY pm.payment_method_id;

-- =====================================================================
-- 16) PAYMENTS
--     Test: show payments with booking and guest information
-- =====================================================================
SELECT
    p.payment_id,
    p.amount,
    p.currency,
    p.status       AS payment_status,
    p.payment_date,
    pm.name        AS payment_method,
    b.booking_id,
    u.email        AS guest_email,
    l.title        AS listing_title
FROM payments p
JOIN payment_methods pm ON pm.payment_method_id = p.payment_method_id
JOIN bookings        b  ON b.booking_id         = p.booking_id
JOIN guests          g  ON g.guest_id           = b.guest_id
JOIN users           u  ON u.user_id            = g.user_id
JOIN listings        l  ON l.listing_id         = b.listing_id
ORDER BY p.payment_date DESC;

-- =====================================================================
-- 17) CALENDAR_DATES
--     Test: list calendar dates and check if they are used in availability
-- =====================================================================
SELECT
    cd.date_id,
    cd.date,
    COUNT(lav.availability_id) AS availability_entries
FROM calendar_dates cd
LEFT JOIN listing_availability lav ON lav.date_id = cd.date_id
GROUP BY cd.date_id, cd.date
ORDER BY cd.date_id;

-- =====================================================================
-- 18) AVAILABILITY_STATUSES
--     Test: list availability statuses and usage counts
-- =====================================================================
SELECT
    ast.status_id,
    ast.name         AS availability_status_name,
    ast.description,
    COUNT(lav.availability_id) AS usage_count
FROM availability_statuses ast
LEFT JOIN listing_availability lav ON lav.status_id = ast.status_id
GROUP BY ast.status_id, ast.name, ast.description
ORDER BY ast.status_id;

-- =====================================================================
-- 19) LISTING_AVAILABILITY
--     Test: show availability records joined with listing, date and status
-- =====================================================================
SELECT
    lav.availability_id,
    l.listing_id,
    l.title,
    cd.date,
    ast.name AS availability_status
FROM listing_availability lav
JOIN listings              l   ON l.listing_id   = lav.listing_id
JOIN calendar_dates        cd  ON cd.date_id     = lav.date_id
JOIN availability_statuses ast ON ast.status_id  = lav.status_id
ORDER BY l.listing_id, cd.date;

-- =====================================================================
-- 20) USER_ROLE_ASSIGNMENTS
--     Test: list user-role assignments with user, role and listing (if any)
-- =====================================================================
SELECT
    ura.assignment_id,
    u.first_name,
    u.last_name,
    r.role_name,
    l.listing_id,
    l.title,
    ura.valid_from,
    ura.valid_to
FROM user_role_assignments ura
JOIN users u ON u.user_id = ura.user_id
JOIN roles r ON r.role_id = ura.role_id
LEFT JOIN listings l ON l.listing_id = ura.listing_id
ORDER BY r.role_name, u.last_name, ura.assignment_id;

/* ======================================================================
   END OF test_queries.sql
====================================================================== */
-- =====================================================================
-- 20) USER_ROLE_ASSIGNMENTS
--     Test: list user-role assignments with user, role and listing (if any)
-- =====================================================================
SELECT
    ura.assignment_id,
    u.first_name,
    u.last_name,
    r.role_name,
    l.listing_id,
    l.title,
    ura.valid_from,
    ura.valid_to
FROM user_role_assignments ura
JOIN users u ON u.user_id = ura.user_id
JOIN roles r ON r.role_id = ura.role_id
LEFT JOIN listings l ON l.listing_id = ura.listing_id
ORDER BY r.role_name, u.last_name, ura.assignment_id;-- =====================================================================
-- 20) USER_ROLE_ASSIGNMENTS
--     Test: list user-role assignments with user, role and listing (if any)
-- =====================================================================
SELECT
    ura.assignment_id,
    u.first_name,
    u.last_name,
    r.role_name,
    l.listing_id,
    l.title,
    ura.valid_from,
    ura.valid_to
FROM user_role_assignments ura
JOIN users u ON u.user_id = ura.user_id
JOIN roles r ON r.role_id = ura.role_id
LEFT JOIN listings l ON l.listing_id = ura.listing_id
ORDER BY r.role_name, u.last_name, ura.assignment_id;-- =====================================================================
-- 19) LISTING_AVAILABILITY
--     Test: show availability records joined with listing, date and status
-- =====================================================================
SELECT
    lav.availability_id,
    l.listing_id,
    l.title,
    cd.date,
    ast.name AS availability_status
FROM listing_availability lav
JOIN listings              l   ON l.listing_id   = lav.listing_id
JOIN calendar_dates        cd  ON cd.date_id     = lav.date_id
JOIN availability_statuses ast ON ast.status_id  = lav.status_id
ORDER BY l.listing_id, cd.date;-- =====================================================================
-- 18) AVAILABILITY_STATUSES
--     Test: list availability statuses and usage counts
-- =====================================================================
SELECT
    ast.status_id,
    ast.name         AS availability_status_name,
    ast.description,
    COUNT(lav.availability_id) AS usage_count
FROM availability_statuses ast
LEFT JOIN listing_availability lav ON lav.status_id = ast.status_id
GROUP BY ast.status_id, ast.name, ast.description
ORDER BY ast.status_id;-- =====================================================================
-- 16) PAYMENTS
--     Test: show payments with booking and guest information
-- =====================================================================
SELECT
    p.payment_id,
    p.amount,
    p.currency,
    p.status       AS payment_status,
    p.payment_date,
    pm.name        AS payment_method,
    b.booking_id,
    u.email        AS guest_email,
    l.title        AS listing_title
FROM payments p
JOIN payment_methods pm ON pm.payment_method_id = p.payment_method_id
JOIN bookings        b  ON b.booking_id         = p.booking_id
JOIN guests          g  ON g.guest_id           = b.guest_id
JOIN users           u  ON u.user_id            = g.user_id
JOIN listings        l  ON l.listing_id         = b.listing_id
ORDER BY p.payment_date DESC;-- =====================================================================
-- 17) CALENDAR_DATES
--     Test: list calendar dates and check if they are used in availability
-- =====================================================================
SELECT
    cd.date_id,
    cd.date,
    COUNT(lav.availability_id) AS availability_entries
FROM calendar_dates cd
LEFT JOIN listing_availability lav ON lav.date_id = cd.date_id
GROUP BY cd.date_id, cd.date
ORDER BY cd.date_id;-- =====================================================================
-- 16) PAYMENTS
--     Test: show payments with booking and guest information
-- =====================================================================
SELECT
    p.payment_id,
    p.amount,
    p.currency,
    p.status       AS payment_status,
    p.payment_date,
    pm.name        AS payment_method,
    b.booking_id,
    u.email        AS guest_email,
    l.title        AS listing_title
FROM payments p
JOIN payment_methods pm ON pm.payment_method_id = p.payment_method_id
JOIN bookings        b  ON b.booking_id         = p.booking_id
JOIN guests          g  ON g.guest_id           = b.guest_id
JOIN users           u  ON u.user_id            = g.user_id
JOIN listings        l  ON l.listing_id         = b.listing_id
ORDER BY p.payment_date DESC;-- =====================================================================
-- 14) BOOKING_STATUS_HISTORY
--     Test: show status history for each booking
-- =====================================================================
SELECT
    bsh.status_history_id,
    bsh.booking_id,
    bsh.old_status,
    bsh.new_status,
    bsh.changed_at
FROM booking_status_history bsh
ORDER BY bsh.booking_id, bsh.changed_at;-- =====================================================================
-- 15) PAYMENT_METHODS
--     Test: list payment methods and how many payments use each
-- =====================================================================
SELECT
    pm.payment_method_id,
    pm.name         AS payment_method_name,
    pm.description,
    COUNT(p.payment_id) AS payment_count
FROM payment_methods pm
LEFT JOIN payments p ON p.payment_method_id = pm.payment_method_id
GROUP BY pm.payment_method_id, pm.name, pm.description
ORDER BY pm.payment_method_id;-- =====================================================================
-- 13) BOOKINGS
--     Test: list bookings with guest and listing details
-- =====================================================================
SELECT
    b.booking_id,
    u.first_name   AS guest_first_name,
    u.last_name    AS guest_last_name,
    l.title        AS listing_title,
    b.check_in_date,
    b.check_out_date,
    b.number_of_guests,
    b.total_price,
    b.current_status
FROM bookings b
JOIN guests  g ON g.guest_id = b.guest_id
JOIN users   u ON u.user_id  = g.user_id
JOIN listings l ON l.listing_id = b.listing_id
ORDER BY b.booking_id;-- =====================================================================
-- 14) BOOKING_STATUS_HISTORY
--     Test: show status history for each booking
-- =====================================================================
SELECT
    bsh.status_history_id,
    bsh.booking_id,
    bsh.old_status,
    bsh.new_status,
    bsh.changed_at
FROM booking_status_history bsh
ORDER BY bsh.booking_id, bsh.changed_at;-- =====================================================================
-- 13) BOOKINGS
--     Test: list bookings with guest and listing details
-- =====================================================================
SELECT
    b.booking_id,
    u.first_name   AS guest_first_name,
    u.last_name    AS guest_last_name,
    l.title        AS listing_title,
    b.check_in_date,
    b.check_out_date,
    b.number_of_guests,
    b.total_price,
    b.current_status
FROM bookings b
JOIN guests  g ON g.guest_id = b.guest_id
JOIN users   u ON u.user_id  = g.user_id
JOIN listings l ON l.listing_id = b.listing_id
ORDER BY b.booking_id;-- =====================================================================
-- 11) LISTING_AMENITIES
--     Test: show all amenities assigned to each listing
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    a.name       AS amenity_name,
    la.extra_fee
FROM listing_amenities la
JOIN listings  l ON l.listing_id  = la.listing_id
JOIN amenities a ON a.amenity_id  = la.amenity_id
ORDER BY l.listing_id, a.name;-- =====================================================================
-- 12) PHOTOS
--     Test: show photos per listing (main photo first)
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    p.photo_id,
    p.url,
    p.is_main,
    p.sort_order
FROM photos p
JOIN listings l ON l.listing_id = p.listing_id
ORDER BY l.listing_id, p.is_main DESC, p.sort_order;-- =====================================================================
-- 12) PHOTOS
--     Test: show photos per listing (main photo first)
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    p.photo_id,
    p.url,
    p.is_main,
    p.sort_order
FROM photos p
JOIN listings l ON l.listing_id = p.listing_id
ORDER BY l.listing_id, p.is_main DESC, p.sort_order;-- =====================================================================
-- 11) LISTING_AMENITIES
--     Test: show all amenities assigned to each listing
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    a.name       AS amenity_name,
    la.extra_fee
FROM listing_amenities la
JOIN listings  l ON l.listing_id  = la.listing_id
JOIN amenities a ON a.amenity_id  = la.amenity_id
ORDER BY l.listing_id, a.name;-- =====================================================================
-- 11) LISTING_AMENITIES
--     Test: show all amenities assigned to each listing
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    a.name       AS amenity_name,
    la.extra_fee
FROM listing_amenities la
JOIN listings  l ON l.listing_id  = la.listing_id
JOIN amenities a ON a.amenity_id  = la.amenity_id
ORDER BY l.listing_id, a.name;-- =====================================================================
-- 10) AMENITIES
--     Test: list amenities and number of listings using each amenity
-- =====================================================================
SELECT
    a.amenity_id,
    a.name                AS amenity_name,
    a.description,
    COUNT(la.listing_id)  AS listing_count
FROM amenities a
LEFT JOIN listing_amenities la ON la.amenity_id = a.amenity_id
GROUP BY a.amenity_id, a.name, a.description
ORDER BY a.amenity_id;-- =====================================================================
-- 10) AMENITIES
--     Test: list amenities and number of listings using each amenity
-- =====================================================================
SELECT
    a.amenity_id,
    a.name                AS amenity_name,
    a.description,
    COUNT(la.listing_id)  AS listing_count
FROM amenities a
LEFT JOIN listing_amenities la ON la.amenity_id = a.amenity_id
GROUP BY a.amenity_id, a.name, a.description
ORDER BY a.amenity_id;-- =====================================================================
-- 9) LISTING_ADDRESSES
--    Test: show listing addresses with city and country
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    la.street,
    la.postal_code,
    ci.name AS city_name,
    co.name AS country_name
FROM listing_addresses la
JOIN listings l  ON l.listing_id  = la.listing_id
JOIN cities   ci ON ci.city_id    = la.city_id
JOIN countries co ON co.country_id = ci.country_id
ORDER BY l.listing_id;-- =====================================================================
-- 10) AMENITIES
--     Test: list amenities and number of listings using each amenity
-- =====================================================================
SELECT
    a.amenity_id,
    a.name                AS amenity_name,
    a.description,
    COUNT(la.listing_id)  AS listing_count
FROM amenities a
LEFT JOIN listing_amenities la ON la.amenity_id = a.amenity_id
GROUP BY a.amenity_id, a.name, a.description
ORDER BY a.amenity_id;-- =====================================================================
-- 7) LISTING_TYPES
--    Test: show listing types and how many listings use each type
-- =====================================================================
SELECT
    lt.listing_type_id,
    lt.name          AS listing_type_name,
    lt.description,
    COUNT(l.listing_id) AS listing_count
FROM listing_types lt
LEFT JOIN listings l ON l.listing_type_id = lt.listing_type_id
GROUP BY lt.listing_type_id, lt.name, lt.description
ORDER BY lt.listing_type_id;-- =====================================================================
-- 8) LISTINGS
--    Test: list listings with host name and listing type
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    l.base_price,
    l.max_guests,
    lt.name           AS listing_type,
    u.first_name      AS host_first_name,
    u.last_name       AS host_last_name
FROM listings l
JOIN listing_types lt ON lt.listing_type_id = l.listing_type_id
JOIN hosts        h  ON h.host_id          = l.host_id
JOIN users        u  ON u.user_id          = h.user_id
ORDER BY l.listing_id;-- =====================================================================
-- 11) LISTING_AMENITIES
--     Test: show all amenities assigned to each listing
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    a.name       AS amenity_name,
    la.extra_fee
FROM listing_amenities la
JOIN listings  l ON l.listing_id  = la.listing_id
JOIN amenities a ON a.amenity_id  = la.amenity_id
ORDER BY l.listing_id, a.name;-- =====================================================================
-- 7) LISTING_TYPES
--    Test: show listing types and how many listings use each type
-- =====================================================================
SELECT
    lt.listing_type_id,
    lt.name          AS listing_type_name,
    lt.description,
    COUNT(l.listing_id) AS listing_count
FROM listing_types lt
LEFT JOIN listings l ON l.listing_type_id = lt.listing_type_id
GROUP BY lt.listing_type_id, lt.name, lt.description
ORDER BY lt.listing_type_id;-- =====================================================================
-- 7) LISTING_TYPES
--    Test: show listing types and how many listings use each type
-- =====================================================================
SELECT
    lt.listing_type_id,
    lt.name          AS listing_type_name,
    lt.description,
    COUNT(l.listing_id) AS listing_count
FROM listing_types lt
LEFT JOIN listings l ON l.listing_type_id = lt.listing_type_id
GROUP BY lt.listing_type_id, lt.name, lt.description
ORDER BY lt.listing_type_id;-- =====================================================================
-- 7) LISTING_TYPES
--    Test: show listing types and how many listings use each type
-- =====================================================================
SELECT
    lt.listing_type_id,
    lt.name          AS listing_type_name,
    lt.description,
    COUNT(l.listing_id) AS listing_count
FROM listing_types lt
LEFT JOIN listings l ON l.listing_type_id = lt.listing_type_id
GROUP BY lt.listing_type_id, lt.name, lt.description
ORDER BY lt.listing_type_id;-- =====================================================================
-- 6) HOSTS
--    Test: list hosts with their linked user data
-- =====================================================================
SELECT
    h.host_id,
    u.user_id,
    u.email,
    u.first_name,
    u.last_name
FROM hosts h
JOIN users u ON u.user_id = h.user_id
ORDER BY h.host_id;-- =====================================================================
-- 5) GUESTS
--    Test: list guests with their linked user data
-- =====================================================================
SELECT
    g.guest_id,
    u.user_id,
    u.email,
    u.first_name,
    u.last_name
FROM guests g
JOIN users u ON u.user_id = g.user_id
ORDER BY g.guest_id;-- =====================================================================
-- 3) USERS
--    Test: show users with their country and (optional) referrer
-- =====================================================================
SELECT
    u.user_id,
    u.email,
    u.first_name,
    u.last_name,
    co.name                    AS country_name,
    ref.email                  AS referred_by_email
FROM users u
LEFT JOIN countries co ON co.country_id = u.country_id
LEFT JOIN users ref    ON ref.user_id   = u.referred_by_id
ORDER BY u.user_id;-- =====================================================================
-- 4) ROLES
--    Test: list all roles
-- =====================================================================
SELECT
    r.role_id,
    r.role_name,
    r.description
FROM roles r
ORDER BY r.role_id;-- =====================================================================
-- 3) USERS
--    Test: show users with their country and (optional) referrer
-- =====================================================================
SELECT
    u.user_id,
    u.email,
    u.first_name,
    u.last_name,
    co.name                    AS country_name,
    ref.email                  AS referred_by_email
FROM users u
LEFT JOIN countries co ON co.country_id = u.country_id
LEFT JOIN users ref    ON ref.user_id   = u.referred_by_id
ORDER BY u.user_id;-- =====================================================================
-- 2) CITIES
--    Test: list cities with their country names
-- =====================================================================
SELECT
    ci.city_id,
    ci.name       AS city_name,
    co.name       AS country_name
FROM cities ci
JOIN countries co ON co.country_id = ci.country_id
ORDER BY co.name, ci.name;-- =====================================================================
-- 1) COUNTRIES
--    Test: list all countries with number of cities per country
-- =====================================================================
SELECT
    co.country_id,
    co.name        AS country_name,
    co.iso_code,
    COUNT(ci.city_id) AS city_count
FROM countries co
LEFT JOIN cities ci ON ci.country_id = co.country_id
GROUP BY co.country_id, co.name, co.iso_code
ORDER BY co.country_id;-- =====================================================================
-- 5) GUESTS
--    Test: list guests with their linked user data
-- =====================================================================
SELECT
    g.guest_id,
    u.user_id,
    u.email,
    u.first_name,
    u.last_name
FROM guests g
JOIN users u ON u.user_id = g.user_id
ORDER BY g.guest_id;-- =====================================================================
-- 8) LISTINGS
--    Test: list listings with host name and listing type
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    l.base_price,
    l.max_guests,
    lt.name           AS listing_type,
    u.first_name      AS host_first_name,
    u.last_name       AS host_last_name
FROM listings l
JOIN listing_types lt ON lt.listing_type_id = l.listing_type_id
JOIN hosts        h  ON h.host_id          = l.host_id
JOIN users        u  ON u.user_id          = h.user_id
ORDER BY l.listing_id;-- =====================================================================
-- 10) AMENITIES
--     Test: list amenities and number of listings using each amenity
-- =====================================================================
SELECT
    a.amenity_id,
    a.name                AS amenity_name,
    a.description,
    COUNT(la.listing_id)  AS listing_count
FROM amenities a
LEFT JOIN listing_amenities la ON la.amenity_id = a.amenity_id
GROUP BY a.amenity_id, a.name, a.description
ORDER BY a.amenity_id;-- =====================================================================
-- 11) LISTING_AMENITIES
--     Test: show all amenities assigned to each listing
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    a.name       AS amenity_name,
    la.extra_fee
FROM listing_amenities la
JOIN listings  l ON l.listing_id  = la.listing_id
JOIN amenities a ON a.amenity_id  = la.amenity_id
ORDER BY l.listing_id, a.name;-- =====================================================================
-- 7) LISTING_TYPES
--    Test: show listing types and how many listings use each type
-- =====================================================================
SELECT
    lt.listing_type_id,
    lt.name          AS listing_type_name,
    lt.description,
    COUNT(l.listing_id) AS listing_count
FROM listing_types lt
LEFT JOIN listings l ON l.listing_type_id = lt.listing_type_id
GROUP BY lt.listing_type_id, lt.name, lt.description
ORDER BY lt.listing_type_id;-- =====================================================================
-- 12) PHOTOS
--     Test: show photos per listing (main photo first)
-- =====================================================================
SELECT
    l.listing_id,
    l.title,
    p.photo_id,
    p.url,
    p.is_main,
    p.sort_order
FROM photos p
JOIN listings l ON l.listing_id = p.listing_id
ORDER BY l.listing_id, p.is_main DESC, p.sort_order;-- =====================================================================
-- 14) BOOKING_STATUS_HISTORY
--     Test: show status history for each booking
-- =====================================================================
SELECT
    bsh.status_history_id,
    bsh.booking_id,
    bsh.old_status,
    bsh.new_status,
    bsh.changed_at
FROM booking_status_history bsh
ORDER BY bsh.booking_id, bsh.changed_at;