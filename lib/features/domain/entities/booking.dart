// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class BookingEntity {
  final String id;
  final String userId;
  final String scheduleId;
  final List<BookingSeat> seats;
  final DateTime createdAt;
  final BookingStatus status;
  final String? paymentId;

  const BookingEntity({
    required this.id,
    required this.userId,
    required this.scheduleId,
    required this.seats,
    required this.createdAt,
    this.status = BookingStatus.pending,
    this.paymentId,
  });
}

@immutable
class BookingSeat {
  final String seatId;
  final int price; // price for that seat (inherited from schedule or seat type)

  const BookingSeat({required this.seatId, required this.price});
}

enum BookingStatus { pending, confirmed, cancelled }
