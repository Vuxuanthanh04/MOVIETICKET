import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tickets/features/domain/entities/schedule.dart';
import '../../../domain/repositories/cinema_repository.dart';
import '../../../domain/repositories/schedule_repository.dart';
import 'schedule_event.dart';
import 'schedule_state.dart';
import 'dart:async';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final ScheduleRepository scheduleRepository;
  final CinemaRepository cinemaRepository;

  ScheduleBloc({
    required this.scheduleRepository,
    required this.cinemaRepository,
  }) : super(ScheduleInitial()) {
    on<LoadSchedulesEvent>(_onLoadSchedules);
  }

  Future<void> _onLoadSchedules(
    LoadSchedulesEvent event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(ScheduleLoading());
    try {
      final schedules = await scheduleRepository.getSchedules(
        movieId: event.movieId,
        date: event.date,
      );

      if (schedules.isEmpty) {
        emit(const ScheduleLoaded(cinemaSchedules: []));
        return;
      }

      final cinemaIds = schedules.map((s) => s.cinemaId).toSet();

      final cinemaDetailsFutures = cinemaIds.map(
        (id) => cinemaRepository.getCinemaById(id),
      );
      final cinemaDetailsResults = await Future.wait(cinemaDetailsFutures);

      final cinemasMap = {
        for (var cinema in cinemaDetailsResults.where((c) => c != null))
          cinema!.id: cinema,
      };

      final groupedSchedules = <String, List<dynamic>>{};
      for (var schedule in schedules) {
        (groupedSchedules[schedule.cinemaId] ??= []).add(schedule);
      }

      final cinemaSchedules = groupedSchedules.entries.map((entry) {
        final cinemaId = entry.key;
        final cinema = cinemasMap[cinemaId]!;
        final scheduleList = entry.value.cast<ScheduleEntity>();
        scheduleList.sort((a, b) => a.startTime.compareTo(b.startTime));
        return CinemaSchedules(cinema: cinema, schedules: scheduleList);
      }).toList();

      emit(ScheduleLoaded(cinemaSchedules: cinemaSchedules));
    } catch (e) {
      emit(ScheduleError(message: 'Failed to load schedules: ${e.toString()}'));
    }
  }
}
