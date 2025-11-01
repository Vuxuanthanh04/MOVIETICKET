import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/entities/schedule.dart';
import '../../../domain/repositories/booking_repository.dart';
import 'seat_selection_event.dart';
import 'seat_selection_state.dart';

class SeatSelectionBloc extends Bloc<SeatSelectionEvent, SeatSelectionState> {
  final BookingRepository bookingRepository;
  final ScheduleEntity schedule;

  SeatSelectionBloc({required this.bookingRepository, required this.schedule})
    : super(const SeatSelectionState()) {
    on<SeatToggledEvent>(_onSeatToggled);
    on<ConfirmBookingEvent>(_onConfirmBooking);
  }

  void _onSeatToggled(
    SeatToggledEvent event,
    Emitter<SeatSelectionState> emit,
  ) {
    final currentSelectedSeats = Set<String>.from(state.selectedSeats);
    if (currentSelectedSeats.contains(event.seatId)) {
      currentSelectedSeats.remove(event.seatId);
    } else {
      currentSelectedSeats.add(event.seatId);
    }
    emit(state.copyWith(selectedSeats: currentSelectedSeats));
  }

  Future<void> _onConfirmBooking(
    ConfirmBookingEvent event,
    Emitter<SeatSelectionState> emit,
  ) async {
    if (state.selectedSeats.isEmpty) return;

    emit(state.copyWith(status: SeatSelectionStatus.loading));
    try {
      final bookingSeats = state.selectedSeats.map((seatId) {
        return BookingSeat(seatId: seatId, price: schedule.price);
      }).toList();

      final bookingToCreate = BookingEntity(
        id: '',
        userId: 'fake-user-id', 
        scheduleId: schedule.id,
        seats: bookingSeats,
        createdAt: DateTime.now(),
        status: BookingStatus.pending,
      );

      final createdBooking = await bookingRepository.createBooking(
        bookingToCreate,
      );

      emit(
        state.copyWith(
          status: SeatSelectionStatus.success,
          createdBooking: createdBooking,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SeatSelectionStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
