import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/review_repository.dart';
import 'movie_detail_event.dart';
import 'movie_detail_state.dart';

class MovieDetailBloc extends Bloc<MovieDetailEvent, MovieDetailState> {
  final ReviewRepository reviewRepository;

  MovieDetailBloc({required this.reviewRepository})
    : super(MovieDetailInitial()) {
    on<LoadMovieReviewsEvent>((event, emit) async {
      emit(MovieDetailLoadingReviews());
      try {
        final reviews = await reviewRepository.getReviewsForMovie(
          event.movieId,
        );
        emit(MovieDetailLoaded(reviews: reviews));
      } catch (e) {
        emit(
          MovieDetailError(message: 'Failed to load reviews: ${e.toString()}'),
        );
      }
    });
  }
}
