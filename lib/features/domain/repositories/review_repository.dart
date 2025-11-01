import '../entities/review.dart';

abstract class ReviewRepository {
  Future<void> addReview(ReviewEntity review);
  Future<List<ReviewEntity>> getReviewsForMovie(String movieId);
  Future<double> getAverageRating(String movieId);
}
