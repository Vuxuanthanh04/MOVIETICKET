import 'package:equatable/equatable.dart';
import '../../../domain/entities/ticket.dart';

enum PaymentProcessStatus { initial, loading, success, failure }

class PaymentState extends Equatable {
  final PaymentProcessStatus status;
  final TicketEntity? createdTicket;
  final String? errorMessage;

  const PaymentState({
    this.status = PaymentProcessStatus.initial,
    this.createdTicket,
    this.errorMessage,
  });

  PaymentState copyWith({
    PaymentProcessStatus? status,
    TicketEntity? createdTicket,
    String? errorMessage,
  }) {
    return PaymentState(
      status: status ?? this.status,
      createdTicket: createdTicket ?? this.createdTicket,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, createdTicket, errorMessage];
}
