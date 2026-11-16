import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
class GetPopularMoviesUsecase {
  final BaseMovieRepo baseMovieRepo;
  GetPopularMoviesUsecase(this.baseMovieRepo);
 Future<Either<Failure,List<Movie>>> excute(){
    return baseMovieRepo.getPopularMovies();
  }
}