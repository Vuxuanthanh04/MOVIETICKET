import 'package:equatable/equatable.dart';
import '../../../domain/entities/review.dart';

abstract class MovieDetailState extends Equatable {
  const MovieDetailState();

  @override
  List<Object> get props => [];
}

class MovieDetailInitial extends MovieDetailState {}

class MovieDetailLoadingReviews extends MovieDetailState {}

class MovieDetailLoaded extends MovieDetailState {
  final List<ReviewEntity> reviews;
  const MovieDetailLoaded({required this.reviews});

  @override
  List<Object> get props => [reviews];
}

class MovieDetailError extends MovieDetailState {
  final String message;
  const MovieDetailError({required this.message});

  @override
  List<Object> get props => [message];
}
