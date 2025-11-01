import '../entities/review.dart';
import '../repositories/review_repository.dart';

class AddReview {
  final ReviewRepository repository;
  AddReview(this.repository);

  Future<void> call(ReviewEntity review) => repository.addReview(review);
}
