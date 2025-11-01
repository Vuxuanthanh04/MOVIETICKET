import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tickets/features/data/datasources/firebase_review_datasource.dart';
import 'package:tickets/features/data/datasources/firebase_ticket_datasource.dart';
import 'package:tickets/features/data/repositories/review_repository_impl.dart';
import 'package:tickets/features/data/repositories/ticket_repository_impl.dart';
import 'datasources/firebase_movie_datasource.dart';
import 'datasources/firebase_cinema_datasource.dart';
import 'datasources/firebase_schedule_datasource.dart';
import 'datasources/firebase_booking_datasource.dart';
import 'datasources/firebase_payment_datasource.dart';
import 'repositories/movie_repository_impl.dart' hide FirebaseMovieDatasource;
import 'repositories/cinema_repository_impl.dart';
import 'repositories/schedule_repository_impl.dart';
import 'repositories/booking_repository_impl.dart';
import 'repositories/payment_repository_impl.dart';
import '../data/datasources/fake.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

class DataModule {
  static const bool useFakeData = true;

  static FirebaseFirestore _createFakeFirestore() {
    final fakeFirestore = FakeFirebaseFirestore();
    final databaseMap = fake[0];

    final movieList = databaseMap['movies'] as List<dynamic>;
    for (final movieJson in movieList) {
      fakeFirestore
          .collection('movies')
          .doc(movieJson['id'] as String)
          .set(movieJson);
    }

    final cinemaList = databaseMap['cinemas'] as List<dynamic>;
    for (final cinemaJson in cinemaList) {
      fakeFirestore
          .collection('cinemas')
          .doc(cinemaJson['id'] as String)
          .set(cinemaJson);
    }

    final scheduleList = databaseMap['schedules'] as List<dynamic>;
    for (final scheduleJson in scheduleList) {
      fakeFirestore
          .collection('schedules')
          .doc(scheduleJson['id'] as String)
          .set(scheduleJson);
    }
    final reviewList = databaseMap['reviews'] as List<dynamic>;
    for (final reviewJson in reviewList) {
      fakeFirestore
          .collection('reviews')
          .doc(reviewJson['id'] as String)
          .set(reviewJson);
    }

    return fakeFirestore;
  }

  static final firestore = useFakeData
      ? _createFakeFirestore()
      : FirebaseFirestore.instance;

  // Datasources
  static final movieDatasource = FirebaseMovieDatasource(firestore);
  static final cinemaDatasource = FirebaseCinemaDatasource(firestore);
  static final scheduleDatasource = FirebaseScheduleDatasource(firestore);
  static final bookingDatasource = FirebaseBookingDatasource(firestore);
  static final paymentDatasource = FirebasePaymentDatasource(firestore);
  static final ticketDatasource = FirebaseTicketDatasource(firestore);
  static final reviewDatasource = FirebaseReviewDatasource(firestore);

  // Repositories
  static final movieRepository = MovieRepositoryImpl(movieDatasource);
  static final cinemaRepository = CinemaRepositoryImpl(cinemaDatasource);
  static final scheduleRepository = ScheduleRepositoryImpl(scheduleDatasource);
  static final bookingRepository = BookingRepositoryImpl(bookingDatasource);
  static final paymentRepository = PaymentRepositoryImpl(paymentDatasource);
  static final reviewRepository = ReviewRepositoryImpl(reviewDatasource);
  static final ticketRepository = TicketRepositoryImpl(ticketDatasource);
}
