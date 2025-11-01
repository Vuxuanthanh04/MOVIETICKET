import 'package:equatable/equatable.dart';

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object> get props => [];
}

class LoadSchedulesEvent extends ScheduleEvent {
  final String movieId;
  final DateTime date;

  const LoadSchedulesEvent({required this.movieId, required this.date});

  @override
  List<Object> get props => [movieId, date];
}
