import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/schedule.dart';

class ScheduleModel {
  final String id;
  final String movieId;
  final String cinemaId;
  final String roomId;
  final DateTime startTime;
  final int price;
  final String format;

  ScheduleModel({
    required this.id,
    required this.movieId,
    required this.cinemaId,
    required this.roomId,
    required this.startTime,
    required this.price,
    this.format = '2D',
  });

  factory ScheduleModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};

    return ScheduleModel(
      id: doc.id,
      movieId: d['movieId'] ?? '',
      cinemaId: d['cinemaId'] ?? '',
      roomId: d['roomId'] ?? '',
      startTime: (d['startTime'] as Timestamp).toDate(),
      price: d['price'] ?? 0,
      format: d['format'] ?? '2D',
    );
  }

    factory ScheduleModel.fromEntity(ScheduleEntity entity) {
        return ScheduleModel(
        id: entity.id,
        movieId: entity.movieId,
        cinemaId: entity.cinemaId,
        roomId: entity.roomId,
        startTime: entity.startTime,
        price: entity.price,
        format: entity.format,
        );
    }

  ScheduleEntity toEntity() => ScheduleEntity(
    id: id,
    movieId: movieId,
    cinemaId: cinemaId,
    roomId: roomId,
    startTime: startTime,
    price: price,
    format: format,
  );

  Map<String, dynamic> toMap() => {
    'movieId': movieId,
    'cinemaId': cinemaId,
    'roomId': roomId,
    'startTime': Timestamp.fromDate(startTime),
    'price': price,
    'format': format,
  };
}
