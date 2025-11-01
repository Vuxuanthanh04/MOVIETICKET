import 'package:equatable/equatable.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/entities/ticket.dart';

abstract class TicketState extends Equatable {
  const TicketState();

  @override
  List<Object> get props => [];
}

class TicketInitial extends TicketState {}

class TicketLoading extends TicketState {}

class TicketLoaded extends TicketState {
  final List<BookingEntity> bookings;
  const TicketLoaded({required this.bookings});

  @override
  List<Object> get props => [bookings];
}

class TicketError extends TicketState {
  final String message;
  const TicketError({required this.message});

  @override
  List<Object> get props => [message];
}

abstract class TicketActionState extends TicketState {
  const TicketActionState();
}

class NavigateToTicketDetail extends TicketActionState {
  final TicketEntity ticket;
  const NavigateToTicketDetail({required this.ticket});

  @override
  List<Object> get props => [ticket];
}

class TicketNavigationError extends TicketActionState {
  final String message;
  const TicketNavigationError({required this.message});

  @override
  List<Object> get props => [message];
}
