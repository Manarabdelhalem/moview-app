import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/exceptions.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/movies/data/data_sources/movie_remote_data_source.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';
import 'package:movie_app/movies/domain/entities/recommendation.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:movie_app/movies/domain/usecases/get_movie_details_use_case.dart';
import 'package:movie_app/movies/domain/usecases/get_recommendation_use_case.dart';

class MovieRepository extends BaseMovieRepo {
  final BaseRemoteDataSource baseRemoteDataSource;
 // MovieRemoteDataSource movieRemoteDataSource=MovieRemoteDataSource();
     MovieRepository(this.baseRemoteDataSource);
  @override
  Future<Either<Failure,List<Movie>>> getNowPlay()async {
    
  try{
      final result= await baseRemoteDataSource.getNowPlayingMovies();
    return Right(result);
  }on ServerException catch(failure){
   return Left( ServerFailure(failure.errorMessageModel.status_message));
  }
  
  }

  @override
  Future<Either<Failure, List<Movie>>> getPopularMovies()async {
  try{
    final result = await baseRemoteDataSource.getPopularMoviews();
    return Right(result);
  }on ServerException catch(failure){
    return Left(ServerFailure(failure.errorMessageModel.status_message));
  }
  }

  @override
  Future<Either<Failure, List<Movie>>> getTopRated() async {
   try{
    final result = await baseRemoteDataSource.getTopRatedMoviews();
    return Right(result);
   } on ServerException catch(failure){
    return Left(ServerFailure(failure.errorMessageModel.status_message));
   }
  }

  @override
  Future<Either<Failure, MovieDetails>> getMovieDetails(MovieDetailsPrameter parameter)async {
    
    try{
      final result = await baseRemoteDataSource.getMovieDetails(parameter);
      return Right(result);
    }on ServerException catch(failure){
      return Left(ServerFailure(failure.errorMessageModel.status_message));
    } 
    
  }

  @override
  Future<Either<Failure, List<Recommendation>>> getRecommendation(RecommendationParameter parameter) async{
    try{
      final result = await baseRemoteDataSource.getRecommendationMovies(parameter);
      return Right(result);
    }on ServerException catch(failure){
      return Left(ServerFailure(failure.errorMessageModel.status_message));
    }
    
  }


}