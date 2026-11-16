import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';

abstract class BaseMovieRepo {
  Future<Either<Failure,List<Movie>>> getNowPlay();
  Future<Either<Failure,List<Movie>>> getPopularMovies();
  Future<Either<Failure,List<Movie>>> getTopRated();

}