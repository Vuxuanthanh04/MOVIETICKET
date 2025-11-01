import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tickets/routes/app_router.dart';
import '../../../data/di.dart';
import '../../../domain/entities/schedule.dart';
import '../bloc/seat_selection_bloc.dart';
import '../bloc/seat_selection_event.dart';
import '../bloc/seat_selection_state.dart';
import '../widgets/cinema_seat.dart';
import '../widgets/screen_indicator.dart';

class SeatSelectionPage extends StatelessWidget {
  final ScheduleEntity schedule;
  const SeatSelectionPage({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    const int rows = 8;
    const int cols = 10;
    const List<String> takenSeats = ["A3", "C5", "D8"];

    return BlocProvider(
      create: (context) => SeatSelectionBloc(
        bookingRepository: DataModule.bookingRepository,
        schedule: schedule,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text("Select Your Seats"),
          backgroundColor: Colors.black,
        ),
        body: Column(
          children: [
            const ScreenIndicator(),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: rows * cols,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                ),
                itemBuilder: (context, index) {
                  final row = index ~/ cols;
                  final col = index % cols;
                  final seatId = "${String.fromCharCode(65 + row)}${col + 1}";

                  return BlocBuilder<SeatSelectionBloc, SeatSelectionState>(
                    builder: (context, state) {
                      SeatStatus status;
                      if (takenSeats.contains(seatId)) {
                        status = SeatStatus.taken;
                      } else if (state.selectedSeats.contains(seatId)) {
                        status = SeatStatus.selected;
                      } else {
                        status = SeatStatus.available;
                      }

                      return CinemaSeat(
                        status: status,
                        onTap: () {
                          context.read<SeatSelectionBloc>().add(
                            SeatToggledEvent(seatId: seatId),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
            // Confirmation Section
            BlocConsumer<SeatSelectionBloc, SeatSelectionState>(
              listener: (context, state) {
                if (state.status == SeatSelectionStatus.success) {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRouter.payment,
                    arguments: state.createdBooking!,
                  );
                }
                if (state.status == SeatSelectionStatus.failure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Booking failed: ${state.errorMessage}"),
                    ),
                  );
                }
              },
              builder: (context, state) {
                final total = state.selectedSeats.length * schedule.price;
                return Container(
                  padding: const EdgeInsets.all(20),
                  color: Colors.grey[900],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${state.selectedSeats.length} seats\nTotal: \$${(total / 1000).toStringAsFixed(0)}k",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                        ),
                        onPressed:
                            state.selectedSeats.isEmpty ||
                                state.status == SeatSelectionStatus.loading
                            ? null
                            : () {
                                context.read<SeatSelectionBloc>().add(
                                  ConfirmBookingEvent(),
                                );
                              },
                        child: state.status == SeatSelectionStatus.loading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Confirm Booking",
                                style: TextStyle(color: Colors.white),
                              ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
