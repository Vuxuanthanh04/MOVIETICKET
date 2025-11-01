import 'package:equatable/equatable.dart';
import '../../../domain/entities/payment.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object> get props => [];
}

class ProcessPaymentEvent extends PaymentEvent {
  final PaymentMethod paymentMethod;
  const ProcessPaymentEvent({required this.paymentMethod});

  @override
  List<Object> get props => [paymentMethod];
}
