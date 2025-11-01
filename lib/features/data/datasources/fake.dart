import 'package:cloud_firestore/cloud_firestore.dart';

// Helper to generate dynamic dates for schedules
DateTime today = DateTime.now();
DateTime tomorrow = DateTime.now().add(const Duration(days: 1));
DateTime dayAfter = DateTime.now().add(const Duration(days: 2));

var fake = [
  {
    "movies": [
      {
        "id": "movie-001",
        "title": "Avengers: Endgame",
        "description":
            "Adrift in space with no food or water, Tony Stark sends a message to Pepper Potts as his oxygen supply starts to dwindle. Meanwhile, the remaining Avengers -- Thor, Black Widow, Captain America and Bruce Banner -- must figure out a way to bring back their vanquished allies for an epic showdown with Thanos -- the evil demigod who decimated the planet and the universe.",
        "genres": ["Action", "Adventure", "Sci-Fi"],
        "cast": ["Robert Downey Jr.", "Chris Evans", "Mark Ruffalo"],
        "posterUrl":
            "https://m.media-amazon.com/images/M/MV5BMTc5MDE2ODcwNV5BMl5BanBnXkFtZTgwMzI2NzQ2NzM@._V1_FMjpg_UX1000_.jpg",
        "trailerUrl": "https://www.youtube.com/watch?v=TcMBFSGVi1c",
        "status": "nowShowing",
      },
      {
        "id": "movie-002",
        "title": "Spider-Man: No Way Home",
        "description":
            "With Spider-Man's identity now revealed, our friendly neighborhood web-slinger is unmasked and no longer able to separate his normal life from the high-stakes of being a superhero.",
        "genres": ["Action", "Adventure", "Fantasy"],
        "cast": ["Tom Holland", "Zendaya", "Benedict Cumberbatch"],
        "posterUrl":
            "https://m.media-amazon.com/images/M/MV5BZWMyYzFjYTYtNTRjYi00OGExLWE2YzgtOGRmYjAxZTU3NzBiXkEyXkFqcGdeQXVyMzQ0MzA0NTM@._V1_FMjpg_UX1000_.jpg",
        "trailerUrl": "https://www.youtube.com/watch?v=JfVOs4VSpmA",
        "status": "nowShowing",
      },
      {
        "id": "movie-003",
        "title": "Dune: Part Two",
        "description":
            "Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.",
        "genres": ["Sci-Fi", "Adventure", "Drama"],
        "cast": ["Timothée Chalamet", "Zendaya"],
        "posterUrl":
            "https://townsquare.media/site/442/files/2021/10/attachment-dune-part-2.jpeg",
        "trailerUrl": "https://www.youtube.com/watch?v=U2Qp5pL3ovA",
        "status": "comingSoon",
      },
    ],
    "cinemas": [
      {
        "id": "cinema-001",
        "name": "CGV Liberty Center",
        "address": "123 Vo Van Tan, District 3",
        "rooms": [
          {"id": "room-1a", "name": "Room 1", "rows": 8, "columns": 10},
          {"id": "room-1b", "name": "Room 2 (IMAX)", "rows": 10, "columns": 12},
        ],
      },
      {
        "id": "cinema-002",
        "name": "Lotte Cinema Giga Mall",
        "address": "456 Pham Van Dong, Thu Duc",
        "rooms": [
          {"id": "room-2a", "name": "Main Hall", "rows": 9, "columns": 11},
        ],
      },
    ],
    "schedules": [
      // --- TODAY'S SCHEDULES ---
      // Avengers at CGV
     {
        "id": "schedule-001",
        "movieId": "movie-001",
        "cinemaId": "cinema-001",
        "roomId": "room-1b",
        "startTime": Timestamp.fromDate(
          DateTime(today.year, today.month, today.day, 14, 0),
        ),
        "price": 150000,
        "format": "IMAX",
      },
      {
        "id": "schedule-002",
        "movieId": "movie-001",
        "cinemaId": "cinema-001",
        "roomId": "room-1a",
        "startTime": Timestamp.fromDate(
          DateTime(today.year, today.month, today.day, 17, 0),
        ),
        "price": 120000,
        "format": "2D",
      },
      {
        "id": "schedule-003",
        "movieId": "movie-002",
        "cinemaId": "cinema-001",
        "roomId": "room-1a",
        "startTime": Timestamp.fromDate(
          DateTime(today.year, today.month, today.day, 18, 30),
        ),
        "price": 135000,
        "format": "3D",
      },
      {
        "id": "schedule-004",
        "movieId": "movie-001",
        "cinemaId": "cinema-002",
        "roomId": "room-2a",
        "startTime": Timestamp.fromDate(
          DateTime(today.year, today.month, today.day, 19, 0),
        ),
        "price": 110000,
        "format": "2D",
      },
      {
        "id": "schedule-005",
        "movieId": "movie-002",
        "cinemaId": "cinema-002",
        "roomId": "room-2a",
        "startTime": Timestamp.fromDate(
          DateTime(today.year, today.month, today.day, 20, 30),
        ),
        "price": 130000,
        "format": "3D",
      },
      {
        "id": "schedule-006",
        "movieId": "movie-001",
        "cinemaId": "cinema-001",
        "roomId": "room-1b",
        "startTime": Timestamp.fromDate(
          DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 14, 0),
        ),
        "price": 150000,
        "format": "IMAX",
      },
      {
        "id": "schedule-007",
        "movieId": "movie-002",
        "cinemaId": "cinema-002",
        "roomId": "room-2a",
        "startTime": Timestamp.fromDate(
          DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 20, 30),
        ),
        "price": 130000,
        "format": "3D",
      },
      {
        "id": "schedule-008",
        "movieId": "movie-001",
        "cinemaId": "cinema-002",
        "roomId": "room-2a",
        "startTime": Timestamp.fromDate(
          DateTime(dayAfter.year, dayAfter.month, dayAfter.day, 19, 0),
        ),
        "price": 110000,
        "format": "2D",
      },
      {
        "id": "schedule-009",
        "movieId": "movie-002",
        "cinemaId": "cinema-001",
        "roomId": "room-1a",
        "startTime": Timestamp.fromDate(
          DateTime(dayAfter.year, dayAfter.month, dayAfter.day, 18, 30),
        ),
        "price": 135000,
        "format": "3D",
      }
    ],
    "reviews": [
      // Reviews for Avengers
      {
        "id": "review-001",
        "movieId": "movie-001",
        "userId": "user123",
        "rating": 5,
        "comment": "Absolutely epic! A perfect conclusion.",
        "createdAt": DateTime.now()
            .subtract(const Duration(days: 5))
            .toIso8601String(),
      },
      {
        "id": "review-002",
        "movieId": "movie-001",
        "userId": "user456",
        "rating": 4,
        "comment": "A bit long, but the final battle was worth it.",
        "createdAt": DateTime.now()
            .subtract(const Duration(days: 4))
            .toIso8601String(),
      },

      // Reviews for Spider-Man
      {
        "id": "review-003",
        "movieId": "movie-002",
        "userId": "user789",
        "rating": 5,
        "comment": "Best Spider-Man movie ever! The nostalgia hit hard.",
        "createdAt": DateTime.now()
            .subtract(const Duration(days: 2))
            .toIso8601String(),
      },
    ],
  },
];
