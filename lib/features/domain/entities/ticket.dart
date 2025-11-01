// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class TicketEntity {
  final String id;
  final String bookingId;
  final String qrData; // Payload to encode into QR
  final DateTime issuedAt;

  const TicketEntity({
    required this.id,
    required this.bookingId,
    required this.qrData,
    required this.issuedAt,
  });
}
