import 'package:get_it/get_it.dart';

import '../../module/movie/data/datasource/movie_remote_data_source.dart';
import '../../module/movie/data/repository/movies_repository.dart';
import '../../module/movie/domain/repository/base_movies_repository.dart';
import '../../module/movie/domain/use_cases/get_now_playing_movies_use_case.dart';
import '../../module/movie/domain/use_cases/get_popular_movies_use_case.dart';
import '../../module/movie/domain/use_cases/get_top_rated_use_case.dart';
import '../../module/movie/presentation/controller/movies_bloc.dart';
final sl=GetIt.instance;
class ServicesLocator {
  void init(){
  //   data source
    sl.registerLazySingleton<BaseMovieRemoteDataSource>(()=>MovieRemoteDataSource());

  // repository
    sl.registerLazySingleton<BaseMoviesRepository>(()=>MoviesRepository(sl()));

  //   use cases
    sl.registerLazySingleton(()=>GetNowPlayingMoviesUseCase());
    sl.registerLazySingleton(()=>GetPopularMoviesUseCase());
    sl.registerLazySingleton(()=>GetTopRatedUseCase());

  //   bloc
    sl.registerFactory(()=>MoviesBloc());

  }
}