import '../entities/payment.dart';
import '../repositories/payment_repository.dart';

class MakePayment {
  final PaymentRepository repository;
  MakePayment(this.repository);

  Future<PaymentEntity> call(PaymentEntity payment) =>
      repository.createPayment(payment);
}
