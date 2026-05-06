# 🏠 Homeshares — Airbnb-Style Relational Database System

> Bachelor Portfolio Project · IU Internationale Hochschule · Applied Artificial Intelligence  
> Module: Database Developer · Grade: **1.3**

---

## Overview

Homeshares is a fully documented relational database system for an Airbnb-like home-sharing platform. It models the core business logic of a platform where private hosts offer listings, guests book stays, and the system processes payments while tracking day-to-day availability.

The project covers all three phases of database development:
- **Conception** — Entity-Relationship Model with specialisations, lookup entities, and ternary relationships
- **Implementation** — Physical SQL schema targeting MySQL/MariaDB (20 tables, 325 rows of test data)
- **Finalization** — Data dictionary, test queries, and documentation

---

## Database Schema

The schema consists of **20 tables** across 6 functional areas:

| Area | Tables |
|---|---|
| Location | `countries`, `cities` |
| Users & Roles | `users`, `roles`, `guests`, `hosts`, `user_role_assignments` |
| Listings | `listings`, `listing_types`, `listing_addresses`, `amenities`, `listing_amenities`, `photos` |
| Bookings | `bookings`, `booking_status_history` |
| Payments | `payments`, `payment_methods` |
| Availability | `listing_availability`, `availability_statuses`, `calendar_dates` |

Key design decisions:
- **Specialisation pattern**: `guests` and `hosts` are 1:1 extensions of `users`
- **Ternary relationships**: `listing_availability` (listing + date + status) and `user_role_assignments` (user + role + listing)
- **Self-referencing FK**: `users.referred_by_id` models referral chains
- **Surrogate PKs** throughout with enforced referential integrity via foreign keys

---

## File Structure

```
homeshares/
├── schema.sql          # DDL: creates database + all 20 tables
├── data.sql            # DML: inserts 325 rows of consistent test data
├── reset.sql           # Drops all tables in correct dependency order
├── test_queries.sql    # Advanced JOIN queries to verify schema behaviour
├── table_selects.sql   # Simple SELECT * per table for quick inspection
└── README.md           # This file
```

---

## Getting Started

### Prerequisites
- MySQL 8.0+ or MariaDB 10.5+

### Setup

```sql
-- 1. Create schema and all tables
source schema.sql;

-- 2. Insert test data
source data.sql;

-- 3. (Optional) Run verification queries
source test_queries.sql;
```

### Reset

```sql
-- Drop all tables and start fresh
source reset.sql;
source schema.sql;
source data.sql;
```

---

## Test Data Summary

| Table | Rows |
|---|---|
| countries | 20 |
| cities | 20 |
| users | 20 |
| guests | 20 |
| hosts | 10 |
| listings | 20 |
| bookings | 20 |
| payments | 20 |
| listing_availability | 20 |
| user_role_assignments | 23 |
| *(all other tables)* | 3–20 |
| **Total** | **325** |

---

## Example Queries

**All active listings with host and address:**
```sql
SELECT l.title, u.first_name, u.last_name, la.street, ci.name AS city
FROM listings l
JOIN hosts h ON l.host_id = h.host_id
JOIN users u ON h.user_id = u.user_id
JOIN listing_addresses la ON l.listing_id = la.listing_id
JOIN cities ci ON la.city_id = ci.city_id
WHERE l.status = 'active';
```

**Booking overview with payment status:**
```sql
SELECT b.booking_id, u.first_name, l.title, b.total_price, p.status AS payment_status
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
JOIN users u ON g.user_id = u.user_id
JOIN listings l ON b.listing_id = l.listing_id
LEFT JOIN payments p ON b.booking_id = p.booking_id;
```

---

## Author

**Hans Moses Holl**  
B.Sc. Applied Artificial Intelligence — IU Internationale Hochschule  
[moses@otthollo.de](mailto:moses@otthollo.de) · [github.com/mosesholl](https://github.com/mosesholl)
