import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetMovies {
  final MovieRepository repository;
  GetMovies(this.repository);

  Future<List<MovieEntity>> call({
    String? query,
    String? cinemaId,
    MovieStatus? status,
  }) {
    return repository.getMovies(
      query: query,
      cinemaId: cinemaId,
      status: status,
    );
  }
}
