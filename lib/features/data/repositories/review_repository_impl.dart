import '../../domain/entities/review.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/firebase_review_datasource.dart';
import '../models/review_model.dart'; 

class ReviewRepositoryImpl implements ReviewRepository {
  final FirebaseReviewDatasource datasource;
  ReviewRepositoryImpl(this.datasource);

  @override
  Future<void> addReview(ReviewEntity review) async {
    final reviewModel = ReviewModel.fromEntity(review);
    await datasource.addReview(reviewModel);
  }

  @override
  Future<List<ReviewEntity>> getReviewsForMovie(String movieId) async {
    final reviewModels = await datasource.getReviewsForMovie(movieId);
    return reviewModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<double> getAverageRating(String movieId) async {
    return await datasource.getAverageRating(movieId);
  }
}
