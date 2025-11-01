import '../entities/payment.dart';

abstract class PaymentRepository {
  Future<PaymentEntity> createPayment(PaymentEntity payment);
  Future<PaymentEntity?> getPaymentById(String id);
}
