import 'package:equatable/equatable.dart';

abstract class SeatSelectionEvent extends Equatable {
  const SeatSelectionEvent();

  @override
  List<Object> get props => [];
}

class SeatToggledEvent extends SeatSelectionEvent {
  final String seatId; // e.g., "A1", "C5"
  const SeatToggledEvent({required this.seatId});

  @override
  List<Object> get props => [seatId];
}

class ConfirmBookingEvent extends SeatSelectionEvent {}
