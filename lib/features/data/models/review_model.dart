import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/review.dart';

class ReviewModel {
  final String id;
  final String movieId;
  final String userId;
  final String comment;
  final int rating;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.movieId,
    required this.userId,
    required this.comment,
    required this.rating,
    required this.createdAt,
  });

  factory ReviewModel.fromEntity(ReviewEntity e) => ReviewModel(
    id: e.id,
    movieId: e.movieId,
    userId: e.userId,
    comment: e.comment ?? '',
    rating: e.rating,
    createdAt: e.createdAt,
  );

  ReviewEntity toEntity() => ReviewEntity(
    id: id,
    movieId: movieId,
    userId: userId,
    comment: comment,
    rating: rating,
    createdAt: createdAt,
  );

  factory ReviewModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    
    DateTime parseCreatedAt() {
      if (d['createdAt'] is Timestamp) {
        return (d['createdAt'] as Timestamp).toDate();
      }
      if (d['createdAt'] is String) {
        return DateTime.parse(d['createdAt'] as String);
      }
      return DateTime.now(); // Fallback
    }

    return ReviewModel(
      id: doc.id,
      movieId: d['movieId'] ?? '',
      userId: d['userId'] ?? '',
      comment: d['comment'] ?? '',
      rating: d['rating'] ?? 0,
      createdAt: parseCreatedAt(),
    );
  }
}
