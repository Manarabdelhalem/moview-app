import 'package:movie_app/core/usecase/base_usecase.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
class GetPopularMoviesUsecase extends BaseUsecase<List<Movie>,Noparameter > {
  final BaseMovieRepo baseMovieRepo;
  GetPopularMoviesUsecase(this.baseMovieRepo);

  @override
  Future<Either<Failure, List<Movie>>> call(Noparameter noparameter)async {
        return baseMovieRepo.getPopularMovies();

  }
}