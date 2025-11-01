import '../entities/movie.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> getMovies({
    String? query,
    String? cinemaId,
    MovieStatus? status,
  });
  Future<MovieEntity?> getMovieById(String id);
  Future<void> addMovie(MovieEntity movie);
  Future<void> updateMovie(MovieEntity movie);
  Future<void> deleteMovie(String id);
}
