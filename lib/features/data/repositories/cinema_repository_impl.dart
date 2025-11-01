import '../../domain/entities/cinema.dart';
import '../../domain/repositories/cinema_repository.dart';
import '../datasources/firebase_cinema_datasource.dart';
import '../models/cinema_model.dart';

class CinemaRepositoryImpl implements CinemaRepository {
  final FirebaseCinemaDatasource datasource;
  CinemaRepositoryImpl(this.datasource);

  @override
  Future<void> addCinema(CinemaEntity cinema) async {
    final model = CinemaModel(
      id: cinema.id,
      name: cinema.name,
      address: cinema.address,
    );
    await datasource.addCinema(model);
  }

  @override
  Future<void> deleteCinema(String id) => datasource.deleteCinema(id);

  @override
  Future<CinemaEntity?> getCinemaById(String id) async {
    final m = await datasource.getCinemaById(id);
    if (m == null) return null;
    final rooms = await datasource.getRooms(id);
    return m.toEntity(rooms.map((r) => r.toEntity()).toList());
  }

  @override
  Future<List<CinemaEntity>> getCinemas() async {
    final list = await datasource.getCinemas();
    final result = <CinemaEntity>[];
    for (final m in list) {
      final rooms = await datasource.getRooms(m.id);
      result.add(m.toEntity(rooms.map((r) => r.toEntity()).toList()));
    }
    return result;
  }

  @override
  Future<void> updateCinema(CinemaEntity cinema) async {
    final model = CinemaModel(
      id: cinema.id,
      name: cinema.name,
      address: cinema.address,
    );
    await datasource.updateCinema(model);
  }
}
