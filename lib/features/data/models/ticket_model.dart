import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/ticket.dart';

class TicketModel {
  final String id;
  final String bookingId;
  final String qrData;
  final DateTime issuedAt;

  TicketModel({
    required this.id,
    required this.bookingId,
    required this.qrData,
    required this.issuedAt,
  });

  factory TicketModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};

    return TicketModel(
      id: doc.id,
      bookingId: d['bookingId'] ?? '',
        qrData: d['qrData'] ?? '',
        issuedAt: (d['issuedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  factory TicketModel.fromEntity(TicketEntity entity) {
    return TicketModel(
      id: entity.id,
      bookingId: entity.bookingId,
      qrData: entity.qrData,
      issuedAt: entity.issuedAt,
    );
  }

  TicketEntity toEntity() => TicketEntity(
    id: id,
    bookingId: bookingId,
    qrData: qrData,
    issuedAt: issuedAt,
  );

  Map<String, dynamic> toMap() => {
    'bookingId': bookingId,
    'qrData': qrData,
    'issuedAt': issuedAt,
  };
}
