import 'package:equatable/equatable.dart';
import '../../../domain/entities/cinema.dart';
import '../../../domain/entities/schedule.dart';

class CinemaSchedules extends Equatable {
  final CinemaEntity cinema;
  final List<ScheduleEntity> schedules;

  const CinemaSchedules({required this.cinema, required this.schedules});

  @override
  List<Object> get props => [cinema, schedules];
}

abstract class ScheduleState extends Equatable {
  const ScheduleState();

  @override
  List<Object> get props => [];
}

class ScheduleInitial extends ScheduleState {}

class ScheduleLoading extends ScheduleState {}

class ScheduleLoaded extends ScheduleState {
  final List<CinemaSchedules> cinemaSchedules;

  const ScheduleLoaded({required this.cinemaSchedules});

  @override
  List<Object> get props => [cinemaSchedules];
}

class ScheduleError extends ScheduleState {
  final String message;
  const ScheduleError({required this.message});

  @override
  List<Object> get props => [message];
}
