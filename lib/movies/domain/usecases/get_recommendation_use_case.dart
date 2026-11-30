import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/usecase/base_usecase.dart';
import 'package:movie_app/movies/domain/entities/recommendation.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:movie_app/movies/domain/usecases/get_movie_details_use_case.dart';

class GetRecommendationUseCase extends BaseUsecase<List<Recommendation>,RecommendationParameter> {
 final BaseMovieRepo baseMovieRepo;
 GetRecommendationUseCase(this.baseMovieRepo);
  @override
  Future<Either<Failure, List<Recommendation>>> call(RecommendationParameter movieId) async{
  return await baseMovieRepo.getRecommendation(movieId); 
     
  }
}
class RecommendationParameter extends Equatable {
  final int id;
  RecommendationParameter(this.id);

  @override
  // TODO: implement props
  List<Object?> get props => [id];
}