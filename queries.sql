

-- EventHive Event Management · queries.sql
-- Database: PostgreSQL  
-- Tables used: users, events, bookings


-- Query 1: Booking History
-- Retrieve all booking records with attendee names and event information.
-- INNER JOIN combines related data from the users and events tables.
-- Results are ordered by booking ID in ascending order.

SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  e.id AS event_id,
  e.title AS event_title,
  b.tickets_booked,
  b.total_price,
  b.status
FROM bookings AS b
INNER JOIN users AS u ON b.attendee_id = u.id
INNER JOIN events AS e ON b.event_id = e.id
ORDER BY b.id ASC;


-- Query 2: Events with No Booking History
-- Retrieve events that do not have any booking records.
-- NOT EXISTS checks whether a booking exists for each event.
-- Events with any booking history, including cancelled bookings, are excluded.

SELECT
  e.id AS event_id,
  e.title,
  e.category
FROM events AS e
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings AS b
  WHERE b.event_id = e.id
);


-- Query 3: Available Tech Events
-- Retrieve available tech events scheduled on or after February 1, 2027, at 9:00 AM (Bangladesh time).
-- WHERE filters events by category, available seats, and event date.
-- Results are ordered by event date, earliest first.

SELECT
  e.id AS event_id,
  e.title,
  e.available_seats,
  e.price
FROM events AS e
WHERE
  e.category = 'tech'
  AND e.available_seats >= 1
  AND e.date >= '2027-02-01 09:00:00+06'
ORDER BY e.date ASC;


-- Query 4: Ticket Sales and Revenue
-- Retrieve events with more than two confirmed bookings.
-- COUNT calculates the number of confirmed bookings.
-- SUM calculates the total tickets sold and total revenue.
-- WHERE excludes cancelled bookings before grouping.
-- GROUP BY groups records for each event.
-- HAVING filters groups with more than two confirmed bookings.
-- Results are ordered by revenue in descending order.

SELECT
  e.id AS event_id,
  e.title,
  COUNT(b.id) AS confirmed_bookings,
  SUM(b.tickets_booked) AS tickets_sold,
  SUM(b.total_price) AS revenue
FROM events AS e
INNER JOIN bookings AS b ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id
HAVING COUNT(b.id) > 2
ORDER BY revenue DESC, e.id ASC;