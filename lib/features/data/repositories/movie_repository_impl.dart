import 'package:tickets/features/data/models/movie_model.dart';

import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/firebase_movie_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final FirebaseMovieDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  @override
  Future<void> addMovie(MovieEntity movie) =>
      datasource.addMovie(MovieModel.fromEntity(movie));

  @override
  Future<void> deleteMovie(String id) => datasource.deleteMovie(id);

  @override
  Future<MovieEntity?> getMovieById(String id) async {
    final m = await datasource.getMovieById(id);
    return m?.toEntity();
  }

  @override
  Future<List<MovieEntity>> getMovies({
    String? query,
    String? cinemaId,
    MovieStatus? status,
  }) async {
    final statusStr = status?.toString().split('.').last;
    final list = await datasource.getMovies(
      query: query,
      cinemaId: cinemaId,
      status: statusStr,
    );
    return list.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> updateMovie(MovieEntity movie) =>
      datasource.updateMovie(MovieModel.fromEntity(movie));
}
