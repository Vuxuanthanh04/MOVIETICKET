import '../entities/booking.dart';

abstract class BookingRepository {
  Future<BookingEntity> createBooking(BookingEntity booking);
  Future<void> cancelBooking(String bookingId);
  Future<List<BookingEntity>> getBookingsByUser(String userId);
  Future<BookingEntity?> getBookingById(String id);
}
