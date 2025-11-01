import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/review_model.dart';

class FirebaseReviewDatasource {
  final FirebaseFirestore firestore;
  FirebaseReviewDatasource(this.firestore);

  CollectionReference get _col => firestore.collection('reviews');

  Future<List<ReviewModel>> getReviewsForMovie(String movieId) async {
    final snap = await _col
        .where('movieId', isEqualTo: movieId)
        .orderBy('createdAt', descending: true)
        .get();

    return snap.docs.map((doc) => ReviewModel.fromDoc(doc)).toList();
  }

  Future<void> addReview(ReviewModel review) async {
    final data = {
      'movieId': review.movieId,
      'userId': review.userId,
      'rating': review.rating,
      'comment': review.comment,
      'createdAt': Timestamp.fromDate(review.createdAt),
    };
    await _col.add(data);
  }

  Future<double> getAverageRating(String movieId) async {
    final snap = await _col.where('movieId', isEqualTo: movieId).get();
    if (snap.docs.isEmpty) return 0.0;

    final total = snap.docs.fold<num>(0, (prev, d) {
      final data = d.data() as Map<String, dynamic>? ?? {};
      return prev + (data['rating'] ?? 0);
    });

    return total / snap.docs.length;
  }
}
