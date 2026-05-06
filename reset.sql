USE homeshares;

-- Drop all tables in the correct order (children first, parents last)
DROP TABLE IF EXISTS
  user_role_assignments,
  listing_availability,
  payments,
  payment_methods,
  booking_status_history,
  bookings,
  photos,
  listing_amenities,
  amenities,
  listing_addresses,
  listings,
  listing_types,
  hosts,
  guests,
  roles,
  users,
  calendar_dates,
  availability_statuses,
  cities,
  countries;
