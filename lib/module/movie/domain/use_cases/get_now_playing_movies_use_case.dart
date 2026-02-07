import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/failure.dart';
import 'package:movies_app/core/services/services_locator.dart';
import 'package:movies_app/module/movie/domain/entities/movie.dart';
import 'package:movies_app/module/movie/domain/repository/base_movies_repository.dart';

class GetNowPlayingMoviesUseCase {

  Future<Either<Failure,List<Movie>>> execute() async {
    return await sl<BaseMoviesRepository>().getNowPlayingMovies();
  }
}
