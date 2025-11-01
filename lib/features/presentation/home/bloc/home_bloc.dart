import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_movies.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetMovies getMovies;

  HomeBloc({required this.getMovies}) : super(HomeInitial()) {
    on<LoadMoviesEvent>((event, emit) async {
      emit(HomeLoading());
      try {
        final movies = await getMovies();
        emit(HomeLoaded(movies: movies));
      } catch (e) {
        emit(HomeError(message: 'Failed to load movies: ${e.toString()}'));
      }
    });
  }
}
