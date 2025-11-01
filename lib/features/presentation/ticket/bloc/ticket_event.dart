import 'package:equatable/equatable.dart';

abstract class TicketEvent extends Equatable {
  const TicketEvent();

  @override
  List<Object> get props => [];
}

class LoadUserTicketsEvent extends TicketEvent {
  final String userId;
  const LoadUserTicketsEvent({required this.userId});

  @override
  List<Object> get props => [userId];
}
class FetchTicketForBookingEvent extends TicketEvent {
  final String bookingId;
  const FetchTicketForBookingEvent({required this.bookingId});

  @override
  List<Object> get props => [bookingId];
}
