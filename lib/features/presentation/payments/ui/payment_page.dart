import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/di.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/entities/payment.dart';
import '../../../../routes/app_router.dart';
import '../bloc/payment_bloc.dart';
import '../bloc/payment_event.dart';
import '../bloc/payment_state.dart';
import '../widgets/payment_summary.dart';

class PaymentPage extends StatelessWidget {
  final BookingEntity booking;
  const PaymentPage({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PaymentBloc(
        paymentRepository: DataModule.paymentRepository,
        ticketRepository: DataModule.ticketRepository,
        booking: booking,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text("Confirm Payment"),
          backgroundColor: Colors.black,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              PaymentSummary(booking: booking),
              const Spacer(),
              BlocConsumer<PaymentBloc, PaymentState>(
                listener: (context, state) {
                  if (state.status == PaymentProcessStatus.success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Payment Successful!"),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRouter.ticketDetail,
                      (route) => route
                          .isFirst,
                      arguments: state.createdTicket!,
                    );
                  }
                  if (state.status == PaymentProcessStatus.failure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Payment Failed: ${state.errorMessage}"),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: state.status == PaymentProcessStatus.loading
                          ? null
                          : () {
                              context.read<PaymentBloc>().add(
                                const ProcessPaymentEvent(
                                  paymentMethod: PaymentMethod.card,
                                ), 
                              );
                            },
                      child: state.status == PaymentProcessStatus.loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Pay Now",
                              style: TextStyle(fontSize: 18),
                            ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
