import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';
import 'package:movie_app/movies/domain/entities/recommendation.dart';
import 'package:movie_app/movies/domain/usecases/get_movie_details_use_case.dart';
import 'package:movie_app/movies/domain/usecases/get_recommendation_use_case.dart';

abstract class BaseMovieRepo {
  Future<Either<Failure,List<Movie>>> getNowPlay();
  Future<Either<Failure,List<Movie>>> getPopularMovies();
  Future<Either<Failure,List<Movie>>> getTopRated();
  Future<Either<Failure,MovieDetails>> getMovieDetails(MovieDetailsPrameter parameter);
  Future<Either<Failure,List<Recommendation>>> getRecommendation(RecommendationParameter parameter);
}