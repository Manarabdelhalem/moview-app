import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/usecase/base_usecase.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';

class GetMovieDetailsUseCase extends BaseUsecase<MovieDetails,MovieDetailsPrameter>{
  final BaseMovieRepo  baseMovieRepo;
  GetMovieDetailsUseCase(this.baseMovieRepo);
  @override
  //parameters id for movie details
  //why we don't use the optioonal parameter
  //to keep Type Safety.because if we use optional parameter we have to follow the contract for any new method will create in the future
  Future<Either<Failure, MovieDetails>> call(MovieDetailsPrameter parameter) async{
   return await baseMovieRepo.getMovieDetails(parameter);
  }
}
//if i want to add more than one parameter
class MovieDetailsPrameter extends Equatable{
  final int id;
  const MovieDetailsPrameter(this.id);
  
  List<Object?> get props => [id];

}