import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/cinema.dart';

class CinemaModel {
  final String id;
  final String name;
  final String? address;

  CinemaModel({required this.id, required this.name, this.address});

  factory CinemaModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return CinemaModel(
      id: doc.id,
      name: d['name'] ?? '',
      address: d['address'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {'name': name, 'address': address};

  CinemaEntity toEntity(List<RoomEntity> rooms) =>
      CinemaEntity(id: id, name: name, address: address, rooms: rooms);
}

class RoomModel {
  final String id;
  final String name;
  final int rows;
  final int columns;

  RoomModel({
    required this.id,
    required this.name,
    required this.rows,
    required this.columns,
  });

  factory RoomModel.fromMap(String id, Map<String, dynamic> m) => RoomModel(
    id: id,
    name: m['name'] ?? '',
    rows: m['rows'] ?? 0,
    columns: m['columns'] ?? 0,
  );

  Map<String, dynamic> toMap() => {
    'name': name,
    'rows': rows,
    'columns': columns,
  };

  RoomEntity toEntity() =>
      RoomEntity(id: id, name: name, rows: rows, columns: columns);
}
