import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../data/di.dart';
import '../../../domain/entities/booking.dart';
import '../../../../routes/app_router.dart';
import '../../../../core/presentation/widget/app.dart';
import '../bloc/ticket_bloc.dart';
import '../bloc/ticket_event.dart';
import '../bloc/ticket_state.dart';

class MyTicketsPage extends StatelessWidget {
  const MyTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TicketBloc(
        bookingRepository: DataModule.bookingRepository,
        ticketRepository: DataModule.ticketRepository,
      )..add(const LoadUserTicketsEvent(userId: 'fake-user-id')),
      child: MainScaffold(
        title: "My Tickets",
        bottomNavIndex: 1,
        body: BlocListener<TicketBloc, TicketState>(
          listener: (context, state) {
            if (state is NavigateToTicketDetail) {
              Navigator.pushNamed(
                context,
                AppRouter.ticketDetail,
                arguments: state.ticket,
              );
            } else if (state is TicketNavigationError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: BlocBuilder<TicketBloc, TicketState>(
            builder: (context, state) {
              if (state is TicketLoading || state is TicketInitial) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TicketLoaded) {
                if (state.bookings.isEmpty) {
                  return const Center(child: Text("You have no tickets yet."));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(8.0),
                  itemCount: state.bookings.length,
                  itemBuilder: (context, index) {
                    final booking = state.bookings[index];
                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 8.0,
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12.0),
                        title: Text(
                          "Booking #${booking.id.substring(0, 8)}...",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text("Schedule ID: ${booking.scheduleId}"),
                            const SizedBox(height: 4),
                            Text(
                              "Seats: ${booking.seats.map((s) => s.seatId).join(', ')}",
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Booked on: ${DateFormat.yMMMd().format(booking.createdAt)}",
                            ),
                          ],
                        ),
                        trailing: Chip(
                          label: Text(
                            booking.status
                                .toString()
                                .split('.')
                                .last
                                .toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                          backgroundColor:
                              booking.status == BookingStatus.confirmed
                              ? Colors.green
                              : booking.status == BookingStatus.pending
                              ? Colors.orange
                              : Colors.red,
                        ),
                        onTap: () {
                          if (booking.status == BookingStatus.confirmed) {
                            context.read<TicketBloc>().add(
                              FetchTicketForBookingEvent(bookingId: booking.id),
                            );
                          }
                        },
                      ),
                    );
                  },
                );
              }

              if (state is TicketError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "Error loading tickets: ${state.message}",
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
