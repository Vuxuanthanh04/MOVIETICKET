import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/booking_model.dart';

class FirebaseBookingDatasource {
  final FirebaseFirestore firestore;
  FirebaseBookingDatasource(this.firestore);

  CollectionReference get _col => firestore.collection('bookings');

  Future<BookingModel> createBooking(BookingModel m) async {
    final docRef = await _col.add(m.toMap());
    final created = await docRef.get();
    return BookingModel.fromDoc(created);
  }

  Future<void> cancelBooking(String bookingId) async {
    await _col.doc(bookingId).update({'status': 'cancelled'});
  }

  Future<List<BookingModel>> getBookingsByUser(String userId) async {
    final snap = await _col.where('userId', isEqualTo: userId).get();
    return snap.docs.map((d) => BookingModel.fromDoc(d)).toList();
  }

  Future<BookingModel?> getBookingById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return BookingModel.fromDoc(doc);
  }
}
