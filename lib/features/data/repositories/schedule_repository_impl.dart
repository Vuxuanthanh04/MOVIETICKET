import '../../domain/entities/schedule.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../datasources/firebase_schedule_datasource.dart';
import '../models/schedule_model.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final FirebaseScheduleDatasource datasource;
  ScheduleRepositoryImpl(this.datasource);

  @override
  Future<void> addSchedule(ScheduleEntity schedule) =>
      datasource.addSchedule(ScheduleModel.fromEntity(schedule));

  @override
  Future<void> deleteSchedule(String id) => datasource.deleteSchedule(id);

  @override
  Future<ScheduleEntity?> getScheduleById(String id) async {
    final model = await datasource.getScheduleById(id);
    return model?.toEntity();
  }

  @override
  Future<List<ScheduleEntity>> getSchedules({
    String? movieId,
    String? cinemaId,
    DateTime? date,
  }) async {
    final modelList = await datasource.getSchedules(
      movieId: movieId,
      cinemaId: cinemaId,
      date: date,
    );
    return modelList.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> updateSchedule(ScheduleEntity schedule) =>
      datasource.updateSchedule(ScheduleModel.fromEntity(schedule));
}
