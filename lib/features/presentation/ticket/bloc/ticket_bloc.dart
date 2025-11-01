import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tickets/features/domain/repositories/ticket_repository.dart';
import '../../../domain/repositories/booking_repository.dart';
import 'ticket_event.dart';
import 'ticket_state.dart';

class TicketBloc extends Bloc<TicketEvent, TicketState> {
  final BookingRepository bookingRepository;
  final TicketRepository ticketRepository;

  TicketBloc({
    required this.bookingRepository,
    required this.ticketRepository,
  }) : super(TicketInitial()) {
    on<LoadUserTicketsEvent>(_onLoadUserTickets);
    on<FetchTicketForBookingEvent>(_onFetchTicketForBooking);
  }

  
  Future<void> _onLoadUserTickets(
    LoadUserTicketsEvent event,
    Emitter<TicketState> emit,
  ) async {
    emit(TicketLoading());
    try {
      final bookings = await bookingRepository.getBookingsByUser(
        event.userId,
      );

      bookings.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      emit(TicketLoaded(bookings: bookings));
    } catch (e) {
      emit(TicketError(message: 'Failed to load tickets: ${e.toString()}'));
    }
  }

  Future<void> _onFetchTicketForBooking(
    FetchTicketForBookingEvent event,
    Emitter<TicketState> emit,
  ) async {
    try {
      final ticket = await ticketRepository.issueTicket(event.bookingId);
      emit(NavigateToTicketDetail(ticket: ticket));
    } catch (e) {
      emit(
        TicketNavigationError(
          message: "Could not fetch ticket: ${e.toString()}",
        ),
      );
    }
  }
}
