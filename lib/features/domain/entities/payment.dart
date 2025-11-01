// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class PaymentEntity {
  final String id;
  final String bookingId;
  final PaymentMethod method;
  final int amount;
  final DateTime paidAt;
  final PaymentStatus status;

  const PaymentEntity({
    required this.id,
    required this.bookingId,
    required this.method,
    required this.amount,
    required this.paidAt,
    this.status = PaymentStatus.success,
  });
}

enum PaymentMethod { momo, zalopay, vnpay, card }

enum PaymentStatus { success, failed, pending }
