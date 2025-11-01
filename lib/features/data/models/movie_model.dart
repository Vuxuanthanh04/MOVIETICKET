import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/movie.dart';

class MovieModel {
  final String id;
  final String title;
  final String? description;
  final List<String> genres;
  final List<String> cast;
  final String? posterUrl;
  final String? trailerUrl;
  final String status; // store as string in Firestore

  MovieModel({
    required this.id,
    required this.title,
    this.description,
    this.genres = const [],
    this.cast = const [],
    this.posterUrl,
    this.trailerUrl,
    this.status = 'comingSoon',
  });

  factory MovieModel.fromEntity(MovieEntity e) => MovieModel(
    id: e.id,
    title: e.title,
    description: e.description,
    genres: e.genres,
    cast: e.cast,
    posterUrl: e.posterUrl,
    trailerUrl: e.trailerUrl,
    status: e.status.toString().split('.').last,
  );

  MovieEntity toEntity() => MovieEntity(
    id: id,
    title: title,
    description: description,
    genres: genres,
    cast: cast,
    posterUrl: posterUrl,
    trailerUrl: trailerUrl,
    status: _statusFromString(status),
  );

  static MovieStatus _statusFromString(String s) {
    switch (s) {
      case 'nowShowing':
        return MovieStatus.nowShowing;
      case 'ended':
        return MovieStatus.ended;
      default:
        return MovieStatus.comingSoon;
    }
  }

  factory MovieModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>? ?? {};
    return MovieModel(
      id: doc.id,
      title: d['title'] ?? '',
      description: d['description'] as String?,
      genres: List<String>.from(d['genres'] ?? []),
      cast: List<String>.from(d['cast'] ?? []),
      posterUrl: d['posterUrl'] as String?,
      trailerUrl: d['trailerUrl'] as String?,
      status: d['status'] ?? 'comingSoon',
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'description': description,
    'genres': genres,
    'cast': cast,
    'posterUrl': posterUrl,
    'trailerUrl': trailerUrl,
    'status': status,
  };
}
