-- Query 1
SELECT
  bookings.id AS booking_id,
  users.name AS attendee_name,
  events.id AS event_id,
  events.title AS event_title,
  tickets_booked,
  total_price,
  status
FROM bookings
INNER JOIN users ON users.id=bookings.attendee_id
INNER JOIN events ON events.id=bookings.event_id
ORDER BY booking_id;