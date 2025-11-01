import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/firebase_booking_datasource.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final FirebaseBookingDatasource datasource;
  BookingRepositoryImpl(this.datasource);

  @override
  Future<BookingEntity> createBooking(BookingEntity booking) async {
    // In this simplified flow (seat lock: C), we assume seats are available at the time
    // of booking creation. Real world: should check seat availability via transaction.

    final model = BookingModel(
      id: booking.id,
      userId: booking.userId,
      scheduleId: booking.scheduleId,
      seats: booking.seats
          .map((s) => {'seatId': s.seatId, 'price': s.price})
          .toList(),
      createdAt: booking.createdAt,
      status: booking.status.toString().split('.').last,
      paymentId: booking.paymentId,
    );

    final created = await datasource.createBooking(model);
    return created.toEntity();
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    // Cancel booking and free seats if any seat documents are used separately.
    await datasource.cancelBooking(bookingId);
  }

  @override
  Future<BookingEntity?> getBookingById(String id) async {
    final m = await datasource.getBookingById(id);
    return m?.toEntity();
  }

  @override
  Future<List<BookingEntity>> getBookingsByUser(String userId) async {
    final list = await datasource.getBookingsByUser(userId);
    return list.map((m) => m.toEntity()).toList();
  }
}
