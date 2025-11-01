import '../entities/cinema.dart';

abstract class CinemaRepository {
  Future<List<CinemaEntity>> getCinemas();
  Future<CinemaEntity?> getCinemaById(String id);
  Future<void> addCinema(CinemaEntity cinema);
  Future<void> updateCinema(CinemaEntity cinema);
  Future<void> deleteCinema(String id);
}
