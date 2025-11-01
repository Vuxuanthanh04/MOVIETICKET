import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/booking.dart';

class BookingModel {
  final String id;
  final String userId;
  final String scheduleId;
  final List<Map<String, dynamic>>
  seats; // [{'seatId': 'A1', 'price': 90000}, ...]
  final DateTime createdAt;
  final String status;
  final String? paymentId;

  BookingModel({
    required this.id,
    required this.userId,
    required this.scheduleId,
    required this.seats,
    required this.createdAt,
    this.status = 'pending',
    this.paymentId,
  });

  factory BookingModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return BookingModel(
      id: doc.id,
      userId: d['userId'] ?? '',
      scheduleId: d['scheduleId'] ?? '',
      seats: List<Map<String, dynamic>>.from(d['seats'] ?? []),
      createdAt: (d['createdAt'] as Timestamp).toDate(),
      status: d['status'] ?? 'pending',
      paymentId: d['paymentId'] as String?,
    );
  }

  BookingEntity toEntity() => BookingEntity(
    id: id,
    userId: userId,
    scheduleId: scheduleId,
    seats: seats
        .map((s) => BookingSeat(seatId: s['seatId'], price: s['price']))
        .toList(),
    createdAt: createdAt,
    status: status == 'confirmed'
        ? BookingStatus.confirmed
        : status == 'cancelled'
        ? BookingStatus.cancelled
        : BookingStatus.pending,
    paymentId: paymentId,
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'scheduleId': scheduleId,
    'seats': seats,
    'createdAt': Timestamp.fromDate(createdAt),
    'status': status,
    'paymentId': paymentId,
  };
}
