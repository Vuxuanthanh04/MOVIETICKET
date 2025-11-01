import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/di.dart';
import '../../../domain/entities/movie.dart';
import '../../../../routes/app_router.dart';
import '../bloc/schedule_bloc.dart';
import '../bloc/schedule_event.dart';
import '../bloc/schedule_state.dart';
import '../widgets/cinema_showtimes_card.dart';
import '../widgets/date_selector.dart';

class SchedulePage extends StatelessWidget {
  final MovieEntity movie;
  const SchedulePage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ScheduleBloc(
            scheduleRepository: DataModule.scheduleRepository,
            cinemaRepository: DataModule.cinemaRepository,
          )..add(
            LoadSchedulesEvent(movieId: movie.id, date: DateTime.now()),
          ),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text("Select Schedule", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.black,
          elevation: 0,
        ),
        body: Column(
          children: [
            // Date Selector Widget
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: BlocBuilder<ScheduleBloc, ScheduleState>(
                builder: (context, state) {
                  return DateSelector(
                    onDateSelected: (selectedDate) {
                      context.read<ScheduleBloc>().add(
                        LoadSchedulesEvent(
                          movieId: movie.id,
                          date: selectedDate,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // Schedules List
            Expanded(
              child: BlocBuilder<ScheduleBloc, ScheduleState>(
                builder: (context, state) {
                  if (state is ScheduleLoading || state is ScheduleInitial) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ScheduleLoaded) {
                    if (state.cinemaSchedules.isEmpty) {
                      return const Center(
                        child: Text(
                          "No showtimes available for this date.",
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: state.cinemaSchedules.length,
                      itemBuilder: (context, index) {
                        final cinemaSchedule = state.cinemaSchedules[index];
                        return CinemaShowtimesCard(
                          cinemaSchedules: cinemaSchedule,
                          onShowtimeSelected: (schedule) {
                            Navigator.pushNamed(
                              context,
                              AppRouter.seatSelection,
                              arguments: schedule,
                            );
                          },
                        );
                      },
                    );
                  }
                  if (state is ScheduleError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
