import '../entities/schedule.dart';
import '../repositories/schedule_repository.dart';

class GetSchedules {
  final ScheduleRepository repository;
  GetSchedules(this.repository);

  Future<List<ScheduleEntity>> call({
    String? movieId,
    String? cinemaId,
    DateTime? date,
  }) {
    return repository.getSchedules(
      movieId: movieId,
      cinemaId: cinemaId,
      date: date,
    );
  }
}
