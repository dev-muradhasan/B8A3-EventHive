# EventHive – Event Management Database

## Project Overview

EventHive is a PostgreSQL database project for an event management system.

It stores users, events, and bookings. It helps manage event organizers, attendees, available seats, and booking information.

The project demonstrates relational database design using Primary Keys, Foreign Keys, constraints, and SQL queries.

It also covers four important SQL concepts: JOINs, existence checks, filtering, and grouping.

---

## Design Considerations

- The database has three tables: `users`, `events`, and `bookings`.
- A user can organize multiple events.
- A user can make multiple bookings.
- An event can have multiple bookings.
- Roles use CHECK constraints instead of ENUM types. Allowed values are `attendee` and `organizer`.
- Booking statuses use CHECK constraints. Allowed values are `confirmed` and `cancelled`.
- Each user's email must be unique.
- The total number of seats must be greater than zero.
- Available seats cannot be negative or greater than total seats.
- Event prices and booking amounts cannot be negative.
- A booking stores its total price at the time of booking.
- Every table has `created_at` and `updated_at` timestamps with default values.
- All ID columns use `SERIAL` to generate IDs automatically.

---

## Database Tables

### 1. Users Table

Stores information about users who use the EventHive system.

**Attributes:**
- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required)
- `role` (attendee or organizer, default attendee)
- `created_at`, `updated_at`

---

### 2. Events Table

Stores information about events created by organizers.

**Attributes:**
- `id` (Primary Key, auto-generated)
- `title` (required)
- `description` (required)
- `category` (required)
- `date` (required)
- `location` (required)
- `total_seats` (greater than 0)
- `available_seats` (between 0 and total_seats)
- `price` (0 or more, default 0)
- `organizer_id` (Foreign Key referencing Users)
- `created_at`, `updated_at`

---

### 3. Bookings Table

Stores booking information and connects users with events.

**Attributes:**
- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing Events)
- `attendee_id` (Foreign Key referencing Users)
- `tickets_booked` (at least 1, default 1)
- `total_price` (0 or more, default 0)
- `status` (confirmed or cancelled, default confirmed)
- `created_at`, `updated_at`

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| Users → Events | 1:N | N:1 | One user can organize multiple events. Each event belongs to one organizer. |
| Users → Bookings | 1:N | N:1 | One user can make multiple bookings. Each booking belongs to one user. |
| Events → Bookings | 1:N | N:1 | One event can have multiple bookings. Each booking belongs to one event. |
| Users ↔ Events | M:N | M:N | A user can book multiple events, and an event can be booked by multiple users. The bookings table manages this relationship. |

---

## ERD

[EventHive Database ERD](https://drawsql.app/teams/murad-hasan/diagrams/eventhive)

---

## queries.sql Explanation

All four SQL queries are written in the `queries.sql` file, in order, and each query is labelled with a comment.

---

### Query 1: INNER JOIN

**Requirement:**

Show all bookings with the attendee's name and event information, including booking details, ordered by booking ID.

**Explanation:**

The bookings table is joined with the users table through `attendee_id` and with the events table through `event_id`, using INNER JOIN.

This query shows the attendee's name, event details, number of tickets booked, total price, and booking status.

Both confirmed and cancelled bookings appear in the result because no status filter is applied.

The result is sorted by booking ID in ascending order.

---

### Query 2: NOT EXISTS

**Requirement:**

Find events that have no booking history.

**Explanation:**

For each event, the inner SELECT checks whether any booking exists for that event.

`NOT EXISTS` keeps an event only when no matching booking is found.

Even if an event has only cancelled bookings, it still has booking history. Therefore, that event will not appear in the result.

---

### Query 3: WHERE

**Requirement:**

Find available tech events scheduled on or after February 1, 2027, at 9:00 AM (Bangladesh time).

**Explanation:**

The WHERE clause applies three conditions using AND:

- The event category must be `tech`.
- The available seats must be greater than zero.
- The event date must be on or after February 1, 2027, at 9:00 AM (Bangladesh time).

Events that do not meet these conditions are filtered out.

The result is sorted by event date in ascending order.

---

### Query 4: GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and show the number of confirmed bookings, tickets sold, and total revenue.

**Explanation:**

The bookings table is joined with the events table to get event information.

The WHERE clause filters out cancelled bookings before grouping.

GROUP BY creates a separate group for each event using its ID and title.

COUNT calculates the number of confirmed bookings, while SUM calculates the total tickets sold and revenue.

HAVING keeps only those events that have more than two confirmed bookings.

Finally, the result is sorted by revenue in descending order and event ID in ascending order.

---

## Key Features

- Three-table relational database design.
- Proper use of Primary Keys and Foreign Keys.
- Unique, NOT NULL, DEFAULT, and CHECK constraints.
- One-to-many and many-to-many relationships.
- Booking history management, including cancelled bookings.
- Event seat availability and price management.
- Use of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM.
- Four SQL queries tested in PostgreSQL using sample data (5 users, 7 events, and 15 bookings).

---

## Viva Video

Your video submission link (Google Drive link or YouTube video link: unlisted or public. Make sure the link is publicly accessible, then paste it here).

[EventHive Viva Video](https://drive.google.com/drive/folders/13oVcpmw8O5oyxdV_khm47tP71OkPNxRH?usp=drive_link)

---

## Conclusion

EventHive demonstrates how a simple event management system can be designed using PostgreSQL.

With three related tables and four practical SQL queries, this project shows how to manage users, events, bookings, and generate useful reports from relational data.



