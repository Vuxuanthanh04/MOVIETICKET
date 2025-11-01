import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

class GetUserBookings {
  final BookingRepository repository;
  GetUserBookings(this.repository);

  Future<List<BookingEntity>> call(String userId) =>
      repository.getBookingsByUser(userId);
}
