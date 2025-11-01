import 'package:cloud_firestore/cloud_firestore.dart';

class FirebasePaymentDatasource {
  final FirebaseFirestore firestore;
  FirebasePaymentDatasource(this.firestore);

  CollectionReference get _col => firestore.collection('payments');

  Future<Map<String, dynamic>> createPayment(
    Map<String, dynamic> paymentData,
  ) async {
    final docRef = await _col.add(paymentData);
    final doc = await docRef.get();
    return doc.data() as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>?> getPaymentById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return doc.data() as Map<String, dynamic>?;
  }
}
