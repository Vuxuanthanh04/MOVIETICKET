// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class ReviewEntity {
  final String id;
  final String movieId;
  final String userId;
  final int rating; // 1..5
  final String? comment;
  final DateTime createdAt;

  const ReviewEntity({
    required this.id,
    required this.movieId,
    required this.userId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });
}
