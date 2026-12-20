# EventHive – Database Design & SQL Queries

## Overview

EventHive is an event management database built with PostgreSQL. It manages users, events, and ticket bookings. It helps organizers manage events and users book tickets.

## Database Tables and Relationships

The database contains three tables:

### 1. Users
Stores user information such as name, email, password, and role (attendee or organizer).

### 2. Events
Stores event information such as title, description, category, date, location, seat availability, price, and organizer ID.

### 3. Bookings
Stores booking information such as event ID, attendee ID, tickets booked, total price, and booking status.

## Table Relationships

- **Users → Events (1:N):** One organizer can create multiple events, but each event belongs to one organizer.
- **Users → Bookings (1:N):** One user can make multiple bookings, but each booking belongs to one user.
- **Events → Bookings (1:N):** One event can have multiple bookings, but each booking belongs to one event.
- **Users ↔ Events (M:N):** Users can book multiple events, and each event can have multiple attendees. This relationship is managed through the Bookings table.

## ERD

- ERD Tool: DrawSQL
- ERD Link: [https://drawsql.app/teams/murad-hasan/diagrams/eventhive]

## Viva Video

- Viva Video Link: [https://drive.google.com/drive/folders/13oVcpmw8O5oyxdV_khm47tP71OkPNxRH?usp=drive_link]