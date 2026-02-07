import 'package:bloc/bloc.dart';
import 'package:movies_app/module/movie/domain/use_cases/get_now_playing_movies_use_case.dart';
import 'package:movies_app/module/movie/presentation/controller/movies_event.dart';
import 'package:movies_app/module/movie/presentation/controller/movies_state.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/enums.dart';
import '../../domain/use_cases/get_popular_movies_use_case.dart';
import '../../domain/use_cases/get_top_rated_use_case.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  MoviesBloc() : super(const MoviesState()) {
    on<GetNowPlayingEvent>((event, emit) async {
      final result = await sl<GetNowPlayingMoviesUseCase>().execute();
      emit( state.copyWith(nowPlayingState: RequestState.loaded));
      result.fold(
        (error) => emit(
          state.copyWith(
            nowPlayingState: RequestState.error,
            nowPlayingMessage: error.message,
          ),
        ),
        (movies) => emit(
          state.copyWith(
            nowPlayingMovies: movies,
            nowPlayingState: RequestState.loaded,
          ),
        ),
      );
    });
    on<GetPopularMoviesEvent>((event, emit) async {
      final result = await sl<GetPopularMoviesUseCase>().execute();
      emit( state.copyWith(popularState: RequestState.loaded));
      result.fold(
        (failure) => emit(
          state.copyWith(
            popularMessage: failure.message,
            popularState: RequestState.error,
          ),
        ),
        (movies) => emit(
          state.copyWith(popularMovies: movies, popularState: RequestState.loaded),
        ),
      );
    });
    on<GetTopRatedMoviesEvent>((event, emit) async {
      emit( state.copyWith(topRatedState: RequestState.loaded));
      final result = await sl<GetTopRatedUseCase>().execute();
      result.fold(
        (failure) => emit(
          state.copyWith(
            topRatedMessage: failure.message,
            topRatedState: RequestState.error,
          ),
        ),
        (movies) => emit(
          state.copyWith(
            topRatedMovies: movies,
            topRatedState: RequestState.loaded,
          ),
        ),
      );
    });
  }
}
