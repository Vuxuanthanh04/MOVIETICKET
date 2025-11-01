import 'package:equatable/equatable.dart';
import '../../../domain/entities/booking.dart';

enum SeatSelectionStatus { initial, loading, success, failure }

class SeatSelectionState extends Equatable {
  final Set<String> selectedSeats;
  final SeatSelectionStatus status;
  final BookingEntity?
  createdBooking;
  final String? errorMessage;

  const SeatSelectionState({
    this.selectedSeats = const {},
    this.status = SeatSelectionStatus.initial,
    this.createdBooking,
    this.errorMessage,
  });

  SeatSelectionState copyWith({
    Set<String>? selectedSeats,
    SeatSelectionStatus? status,
    BookingEntity? createdBooking,
    String? errorMessage,
  }) {
    return SeatSelectionState(
      selectedSeats: selectedSeats ?? this.selectedSeats,
      status: status ?? this.status,
      createdBooking: createdBooking ?? this.createdBooking,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    selectedSeats,
    status,
    createdBooking,
    errorMessage,
  ];
}
