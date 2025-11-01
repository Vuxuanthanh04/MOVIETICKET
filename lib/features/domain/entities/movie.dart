// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

@immutable
class MovieEntity {
  final String id;
  final String title;
  final String? description;
  final List<String> genres;
  final List<String> cast;
  final String? posterUrl;
  final String? trailerUrl;
  final MovieStatus status; // Sắp chiếu / Đang chiếu / Đã ngừng

  const MovieEntity({
    required this.id,
    required this.title,
    this.description,
    this.genres = const [],
    this.cast = const [],
    this.posterUrl,
    this.trailerUrl,
    this.status = MovieStatus.comingSoon,
  });

  get genre => null;
}

enum MovieStatus { comingSoon, nowShowing, ended }
