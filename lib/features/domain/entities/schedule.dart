// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class ScheduleEntity {
  final String id;
  final String movieId;
  final String cinemaId;
  final String roomId;
  final DateTime startTime;
  final int price; // Giá vé (đơn vị nhỏ nhất, ví dụ: VND)
  final String format; // 2D / 3D / IMAX ...

  const ScheduleEntity({
    required this.id,
    required this.movieId,
    required this.cinemaId,
    required this.roomId,
    required this.startTime,
    required this.price,
    this.format = '2D',
  });
}
