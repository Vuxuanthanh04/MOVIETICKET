import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

class CreateBooking {
  final BookingRepository repository;
  CreateBooking(this.repository);

  Future<BookingEntity> call(BookingEntity booking) =>
      repository.createBooking(booking);
}
