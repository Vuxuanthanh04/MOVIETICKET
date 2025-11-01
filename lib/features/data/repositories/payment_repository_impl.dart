import '../../domain/entities/payment.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/firebase_payment_datasource.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final FirebasePaymentDatasource datasource;
  PaymentRepositoryImpl(this.datasource);

  @override
  Future<PaymentEntity> createPayment(PaymentEntity payment) async {
    final data = {
      'bookingId': payment.bookingId,
      'method': payment.method.toString().split('.').last,
      'amount': payment.amount,
      'paidAt': Timestamp.fromDate(payment.paidAt),
      'status': payment.status.toString().split('.').last,
    };

    final stored = await datasource.createPayment(data);
    final id = stored['id'] ?? (stored['docId'] ?? '');

    return PaymentEntity(
      id: id,
      bookingId: payment.bookingId,
      method: payment.method,
      amount: payment.amount,
      paidAt: payment.paidAt,
      status: payment.status,
    );
  }

  @override
  Future<PaymentEntity?> getPaymentById(String id) async {
    final data = await datasource.getPaymentById(id);
    if (data == null) return null;

    return PaymentEntity(
      id: id,
      bookingId: data['bookingId'],
      method: PaymentMethod.values.firstWhere(
        (e) => e.toString().split('.').last == data['method'],
      ),
      amount: data['amount'],
      paidAt: (data['paidAt'] as Timestamp).toDate(),
      status: PaymentStatus.values.firstWhere(
        (e) => e.toString().split('.').last == data['status'],
      ),
    );
  }
}
