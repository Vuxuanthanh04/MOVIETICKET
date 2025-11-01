// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class CinemaEntity {
  final String id;
  final String name;
  final String? address;
  final List<RoomEntity> rooms;

  const CinemaEntity({
    required this.id,
    required this.name,
    this.address,
    this.rooms = const [],
  });
}

@immutable
class RoomEntity {
  final String id;
  final String name;
  final int rows;
  final int columns;

  /// Optional: seat layout or metadata can be provided by data source
  const RoomEntity({
    required this.id,
    required this.name,
    required this.rows,
    required this.columns,
  });
}

@immutable
class SeatEntity {
  final String id;
  final String label; // e.g. A1
  final SeatType type;

  const SeatEntity({
    required this.id,
    required this.label,
    this.type = SeatType.regular,
  });
}

enum SeatType { regular, vip, accessible }
