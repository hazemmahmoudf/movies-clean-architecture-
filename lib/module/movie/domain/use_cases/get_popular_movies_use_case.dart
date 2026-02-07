import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/failure.dart';
import 'package:movies_app/module/movie/domain/entities/movie.dart';
import 'package:movies_app/module/movie/domain/repository/base_movies_repository.dart';

import '../../../../core/services/services_locator.dart';

class GetPopularMoviesUseCase {


  Future<Either<Failure,List<Movie>>> execute() async {
    return sl<BaseMoviesRepository>().getPopularMovies();
  }
}
