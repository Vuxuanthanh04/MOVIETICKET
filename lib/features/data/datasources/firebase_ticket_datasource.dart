import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ticket_model.dart';

class FirebaseTicketDatasource {
  final FirebaseFirestore firestore;
  FirebaseTicketDatasource(this.firestore);

  CollectionReference get _col => firestore.collection('tickets');

  Future<TicketModel> issueTicket(String bookingId) async {
    final issuedAt = DateTime.now();
    final qrPayload = {
      'bookingId': bookingId,
      'issuedAt': issuedAt.toIso8601String(),
    };

    final docRef = await _col.add({
      'bookingId': bookingId,
      'qrData': qrPayload.toString(), 
      'issuedAt': Timestamp.fromDate(issuedAt),
    });

    final doc = await docRef.get();
    return TicketModel.fromDoc(doc);
  }

  Future<TicketModel?> getTicketById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return TicketModel.fromDoc(doc);
  }
}
