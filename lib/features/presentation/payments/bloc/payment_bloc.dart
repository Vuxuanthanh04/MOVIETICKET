
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/entities/payment.dart'; 
import '../../../domain/repositories/payment_repository.dart';
import '../../../domain/repositories/ticket_repository.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository paymentRepository;
  final TicketRepository ticketRepository;
  final BookingEntity booking;

  PaymentBloc({
    required this.paymentRepository,
    required this.ticketRepository,
    required this.booking,
  }) : super(const PaymentState()) {
    on<ProcessPaymentEvent>(_onProcessPayment);
  }

  Future<void> _onProcessPayment(
    ProcessPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(state.copyWith(status: PaymentProcessStatus.loading));

    try {
      final totalAmount = booking.seats.fold<int>(0, (sum, seat) => sum + seat.price);
      
      final paymentToCreate = PaymentEntity(
        id: '',
        bookingId: booking.id,
        method: event.paymentMethod,
        amount: totalAmount,
        paidAt: DateTime.now(),
        status: PaymentStatus.success, 
      );
      
      await paymentRepository.createPayment(paymentToCreate);
      
      final createdTicket = await ticketRepository.issueTicket(booking.id);

      emit(state.copyWith(
        status: PaymentProcessStatus.success, 
        createdTicket: createdTicket,
      ));

    } catch (e) {
      emit(state.copyWith(
        status: PaymentProcessStatus.failure, 
        errorMessage: e.toString(),
      ));
    }
  }
}