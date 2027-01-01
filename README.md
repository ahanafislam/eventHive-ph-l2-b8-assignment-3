
# EventHive: Event Ticket Booking System

## Project Overview

EventHive is a PostgreSQL database project for booking event tickets.

It stores users, events and bookings. It also answers useful questions, like which events have never been booked and how much money the popular events have made.

----------

## Design Considerations

-   The database has three tables: `users`, `events` and `bookings`.
-   Both attendees and organizers can book tickets, but organizers can't book their own events.
-   One booking can have more than one ticket.
-   A confirmed booking reduces the available seats. It is rejected if there are not enough seats.
-   A cancelled booking gives the seats back. The record stays, but it is not counted in sales or revenue.
-   A booking keeps the total from the day it was made, even if the ticket price changes later.
-   Available seats always stay between zero and the total seats.
-   Passwords are stored as hashes, never as plain text.
-   Every table has `created_at` and `updated_at` timestamps.

----------

## Database Tables

### Users

Stores the people who use EventHive.

-   `id` (Primary Key, auto-generated)
-   `name` (required)
-   `email` (required, unique)
-   `password` (required, hashed)
-   `role` (attendee or organizer, default attendee)
-   `created_at`, `updated_at`

### Events

Stores the events created by organizers.

-   `id` (Primary Key, auto-generated)
-   `title` (required, two events can have the same title)
-   `description`, `category`, `date`, `location` (required)
-   `total_seats` (greater than 0)
-   `available_seats` (between 0 and total seats)
-   `price` (0 or more, two decimal places)
-   `organizer_id` (Foreign Key referencing users)
-   `created_at`, `updated_at`

### Bookings

Stores every ticket booking. It connects users and events.

-   `id` (Primary Key, auto-generated)
-   `event_id` (Foreign Key referencing events)
-   `attendee_id` (Foreign Key referencing users)
-   `tickets_booked` (at least 1)
-   `total_price` (0 or more, saved at booking time)
-   `status` (confirmed or cancelled, default confirmed)
-   `created_at`, `updated_at`

----------

## Table Relationships

Relationship

Forward

Reverse

Meaning

User → Events

1:N

N:1

An organizer can run zero or more events. Each event has one organizer.

User → Bookings

1:N

N:1

A user can make zero or more bookings. Each booking belongs to one user.

Event → Bookings

1:N

N:1
# EventHive: Event Ticket Booking System

## Project Overview

EventHive is a PostgreSQL database project for booking event tickets.

It stores users, events and bookings. It also answers useful questions, like which events have never been booked and how much money the popular events have made.

----------

## Design Considerations

-   The database has three tables: `users`, `events` and `bookings`.
-   Both attendees and organizers can book tickets, but organizers can't book their own events.
-   One booking can have more than one ticket.
-   A confirmed booking reduces the available seats. It is rejected if there are not enough seats.
-   A cancelled booking gives the seats back. The record stays, but it is not counted in sales or revenue.
-   A booking keeps the total from the day it was made, even if the ticket price changes later.
-   Available seats always stay between zero and the total seats.
-   Passwords are stored as hashes, never as plain text.
-   Every table has `created_at` and `updated_at` timestamps.

----------

## Database Tables

### Users

Stores the people who use EventHive.

-   `id` (Primary Key, auto-generated)
-   `name` (required)
-   `email` (required, unique)
-   `password` (required, hashed)
-   `role` (attendee or organizer, default attendee)
-   `created_at`, `updated_at`

### Events

Stores the events created by organizers.

-   `id` (Primary Key, auto-generated)
-   `title` (required, two events can have the same title)
-   `description`, `category`, `date`, `location` (required)
-   `total_seats` (greater than 0)
-   `available_seats` (between 0 and total seats)
-   `price` (0 or more, two decimal places)
-   `organizer_id` (Foreign Key referencing users)
-   `created_at`, `updated_at`

### Bookings

Stores every ticket booking. It connects users and events.

-   `id` (Primary Key, auto-generated)
-   `event_id` (Foreign Key referencing events)
-   `attendee_id` (Foreign Key referencing users)
-   `tickets_booked` (at least 1)
-   `total_price` (0 or more, saved at booking time)
-   `status` (confirmed or cancelled, default confirmed)
-   `created_at`, `updated_at`

----------


## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User → Events | 1:N | N:1 | An organizer can run zero or more events. Each event has one organizer. |
| User → Bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Event → Bookings | 1:N | N:1 | An event can have zero or more bookings. Each booking is for one event. |
| Users ↔ Events | M:N | M:N | A user can attend many events and an event can have many attendees. The bookings table sits in the middle and holds extra data such as tickets, total price and status. |

---

## ERD

[View the EventHive ERD](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=classic&highlight=0000ff&edit=_blank&layers=1&nav=1&title=EventHive_ERD_PH_ASSIGNMENT_3.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1AXWAETxsBVYHSxOtMVB6rui-ZU1VF8yo%26export%3Ddownload)

----------

## SQL Queries

All four queries are in `queries.sql`, in order, and each one is labelled with a comment.

### Query 1: Booking history (INNER JOIN)

Shows every booking with the attendee's name and the event title.

I joined `bookings` with `users` and `events` using `INNER JOIN`. Cancelled bookings are included too, and the list is sorted by booking ID.

### Query 2: Events with no booking history (NOT EXISTS)

Finds events that nobody has ever booked.

For each event, the subquery looks for a booking. `NOT EXISTS` keeps the event only if it finds nothing. An event with only cancelled bookings still has history, so it is not shown.

### Query 3: Available tech events (WHERE)

Shows tech events that still have seats and start on or after 1 February 2027 at 09:00 (Dhaka time).

I used `WHERE` with `AND` to check all the conditions. The results are sorted by date, then by event ID.

### Query 4: Ticket sales and revenue (GROUP BY and HAVING)

Shows events with more than two confirmed bookings, along with tickets sold and revenue.

`WHERE` removes cancelled bookings first. `GROUP BY` makes one group for each event, and `HAVING` keeps only the groups with more than two bookings. The highest revenue comes first.

----------

## Viva Video

[Watch the viva video](https://drive.google.com/drive/folders/1cpyrhoNjFaWkO9rLDNBgSa9LOI-vjhJf?usp=sharing)

----------

## Conclusion

EventHive shows how an event booking system can be built with three connected tables, and how SQL can turn that data into useful reports.

An event can have zero or more bookings. Each booking is for one event.

Users ↔ Events

M:N

M:N

A user can attend many events, and an event can have many attendees. The `bookings` table connects them.

----------

## ERD

[View the EventHive ERD](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=classic&highlight=0000ff&edit=_blank&layers=1&nav=1&title=EventHive_ERD_PH_ASSIGNMENT_3.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1AXWAETxsBVYHSxOtMVB6rui-ZU1VF8yo%26export%3Ddownload)

----------

## SQL Queries

All four queries are in `queries.sql`, in order, and each one is labelled with a comment.

### Query 1: Booking history (INNER JOIN)

Shows every booking with the attendee's name and the event title.

I joined `bookings` with `users` and `events` using `INNER JOIN`. Cancelled bookings are included too, and the list is sorted by booking ID.

### Query 2: Events with no booking history (NOT EXISTS)

Finds events that nobody has ever booked.

For each event, the subquery looks for a booking. `NOT EXISTS` keeps the event only if it finds nothing. An event with only cancelled bookings still has history, so it is not shown.

### Query 3: Available tech events (WHERE)

Shows tech events that still have seats and start on or after 1 February 2027 at 09:00 (Dhaka time).

I used `WHERE` with `AND` to check all the conditions. The results are sorted by date, then by event ID.

### Query 4: Ticket sales and revenue (GROUP BY and HAVING)

Shows events with more than two confirmed bookings, along with tickets sold and revenue.

`WHERE` removes cancelled bookings first. `GROUP BY` makes one group for each event, and `HAVING` keeps only the groups with more than two bookings. The highest revenue comes first.

----------

## Viva Video

[Watch the viva video](https://drive.google.com/drive/folders/1cpyrhoNjFaWkO9rLDNBgSa9LOI-vjhJf?usp=sharing)

----------

## Conclusion

EventHive shows how an event booking system can be built with three connected tables, and how SQL can turn that data into useful reports.