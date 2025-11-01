import '../entities/schedule.dart';

abstract class ScheduleRepository {
  Future<List<ScheduleEntity>> getSchedules({
    String? movieId,
    String? cinemaId,
    DateTime? date,
  });
  Future<ScheduleEntity?> getScheduleById(String id);
  Future<void> addSchedule(ScheduleEntity schedule);
  Future<void> updateSchedule(ScheduleEntity schedule);
  Future<void> deleteSchedule(String id);
}
