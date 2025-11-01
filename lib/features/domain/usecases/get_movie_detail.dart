import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetMovieDetail {
  final MovieRepository repository;
  GetMovieDetail(this.repository);

  Future<MovieEntity?> call(String id) => repository.getMovieById(id);
}
