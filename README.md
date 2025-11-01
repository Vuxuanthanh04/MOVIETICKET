# tickets
### The User Flow: Pages, UI, and Repositories

#### 1. Path: `/home`
*   **Page:** `HomePage`
*   **What the user sees:** A grid of movie posters, categorized into "Now Showing" and "Coming Soon".
*   **Repository Used:** `MovieRepository`. The page calls `movieRepository.getMovies()` to fetch the list of all movies to display.

#### 2. Path: `/movie-detail`
*   **Page:** `MovieDetailPage`
*   **What the user sees:** Detailed info for a single movie (large poster, description, cast). It will also show existing reviews for that movie and have a big "Get Tickets" button.
*   **Repositories Used:**
    *   `MovieRepository`: It doesn't need to call this again, as the `MovieEntity` object is passed directly to this page from `HomePage`.
    *   `ReviewRepository`: The page will call `reviewRepository.getReviewsForMovie(movieId)` to fetch and display a list of user comments and ratings at the bottom.

#### 3. Path: `/schedule`
*   **Page:** `SchedulePage`
*   **What the user sees:** This page is for choosing *when* and *where* to watch the movie. It will show a list of dates (Today, Tomorrow, etc.). When the user selects a date, it shows a list of Cinemas. Under each Cinema, it shows the available showtimes.
*   **Repositories Used:**
    *   `ScheduleRepository`: This is the main worker. The page will call `scheduleRepository.getSchedules(movieId: '...', date: '...')` to find all showtimes for the selected movie on the selected date.
    *   `CinemaRepository`: The page gets a list of `ScheduleEntity` objects. Each one has a `cinemaId`. The page will then call `cinemaRepository.getCinemaById(cinemaId)` to get the cinema's name and address to display it nicely in a list.

#### 4. Path: `/seat-selection`
*   **Page:** `SeatSelectionPage`
*   **What the user sees:** A grid representing the seats in the cinema room. They can tap on available seats to select them. It will show the total price update as they select seats. There's a "Confirm Booking" button.
*   **Repositories Used:**
    *   `ScheduleRepository`: It needs the details of the selected schedule (passed from the previous page), especially the `price`.
    *   `BookingRepository`: When the user clicks "Confirm Booking", the page calls `bookingRepository.createBooking(...)`. This creates a `pending` booking in the database and then navigates the user to the payment page.

#### 5. Path: `/payment`
*   **Page:** `PaymentPage`
*   **What the user sees:** A summary of their booking (movie, time, seats, total price) and options to pay (e.g., "Pay with Card", "Pay with Momo").
*   **Repositories Used:**
    *   `PaymentRepository`: When the user clicks "Pay", the page calls `paymentRepository.createPayment(...)`.
    *   `TicketRepository`: **Crucially, after a successful payment**, the page will immediately call `ticketRepository.issueTicket(bookingId)`. This generates the final ticket.
    *   `BookingRepository`: It might also update the original booking's status from `pending` to `confirmed`.

#### 6. Path: `/ticket-detail/:id`
*   **Page:** `TicketDetailPage`
*   **What the user sees:** The final, confirmed ticket. This is the success screen. It shows a QR code, movie name, cinema, time, and seat numbers. This is what they show at the cinema.
*   **Repository Used:** `TicketRepository`. The page receives a ticket ID and calls `ticketRepository.getTicketById(ticketId)` to display the details.

#### 7. Path: `/my-tickets` (A page in the user's profile area)
*   **Page:** `MyTicketsPage`
*   **What the user sees:** A list of all their past and upcoming tickets.
*   **Repositories Used:**
    *   `BookingRepository`: This is the primary source. The page will call `bookingRepository.getBookingsByUser(userId)` to get a list of all their bookings (both upcoming and past). It can then display this list to the user.
    *   `TicketRepository`: If needed, it could fetch the specific ticket details for each booking.

---

### Summary Table

| Path                  | Page Name           | Primary Job                               | Repositories Used                                           |
| --------------------- | ------------------- | ----------------------------------------- | ----------------------------------------------------------- |
| `/home`               | HomePage            | Show list of movies                       | `MovieRepository`                                           |
| `/movie-detail`       | MovieDetailPage     | Show movie info & reviews, "Get Tickets"  | `ReviewRepository`                                          |
| `/schedule`           | SchedulePage        | Choose date, cinema, and showtime         | `ScheduleRepository`, `CinemaRepository`                    |
| `/seat-selection`     | SeatSelectionPage   | Select seats, create a pending booking    | `BookingRepository`                                         |
| `/payment`            | PaymentPage         | Pay for the booking, generate a ticket    | `PaymentRepository`, `TicketRepository`, `BookingRepository` |
| `/ticket-detail/:id`  | TicketDetailPage    | Display the final QR code ticket          | `TicketRepository`                                          |
| `/my-tickets`         | MyTicketsPage       | Show a user's ticket history              | `BookingRepository`, `TicketRepository`                     |
