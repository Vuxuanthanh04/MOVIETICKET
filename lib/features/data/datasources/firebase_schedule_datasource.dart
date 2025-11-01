import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/schedule_model.dart';

class FirebaseScheduleDatasource {
  final FirebaseFirestore firestore;
  FirebaseScheduleDatasource(this.firestore);

  CollectionReference get _col => firestore.collection('schedules');

  Future<List<ScheduleModel>> getSchedules({
    String? movieId,
    String? cinemaId,
    DateTime? date,
  }) async {
    Query q = _col;
    if (movieId != null) q = q.where('movieId', isEqualTo: movieId);
    if (cinemaId != null) q = q.where('cinemaId', isEqualTo: cinemaId);
    if (date != null) {
      final start = DateTime(date.year, date.month, date.day);
      final end = start.add(Duration(days: 1));
      q = q
          .where('startTime', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('startTime', isLessThan: Timestamp.fromDate(end));
    }

    final snap = await q.get();
    return snap.docs.map((d) => ScheduleModel.fromDoc(d)).toList();
  }

  Future<ScheduleModel?> getScheduleById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return ScheduleModel.fromDoc(doc);
  }

  Future<void> addSchedule(ScheduleModel s) => _col.add(s.toMap());
  Future<void> updateSchedule(ScheduleModel s) =>
      _col.doc(s.id).update(s.toMap());
  Future<void> deleteSchedule(String id) => _col.doc(id).delete();
}
