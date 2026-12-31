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

-- Query 2
SELECT
  id AS event_id,
  title,
  category
FROM
  events
WHERE
  NOT EXISTS (
    SELECT
      event_id
    FROM
      bookings
    WHERE
      event_id = events.id
  )
ORDER BY event_id ASC;

-- Query 3
SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats >= 1
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY
  date ASC,
  event_id ASC;

-- Query 4
SELECT
  events.id AS event_id,
  events.title,
  COUNT(*) AS confirmed_bookings,
  SUM(tickets_booked) AS tickets_sold,
  SUM(total_price) AS revenue
FROM
  bookings
  INNER JOIN events ON bookings.event_id = events.id
WHERE
  bookings.status = 'confirmed'
GROUP BY
  events.id
HAVING
  COUNT(*) > 2
ORDER BY
  revenue DESC, event_id ASC;