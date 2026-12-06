import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movies/domain/usecases/get_movie_details_use_case.dart';
import 'package:movie_app/movies/domain/usecases/get_recommendation_use_case.dart';
import 'package:movie_app/movies/presentation/controllers/movie_details_event.dart';
import 'package:movie_app/movies/presentation/controllers/movie_details_state.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent,MovieDetailsState> {
  MovieDetailsBloc(this.getMovieDetailsUsecase,this.getRecommendationUsecase) : super(const MovieDetailsState())
  {
    on<GetMovieDetailsEvent>(_getDetailsMovie);
    on<GetMovieRecommendationEvent>(_getRecommendationMovies);
  }
  final GetMovieDetailsUseCase getMovieDetailsUsecase;
  final GetRecommendationUseCase getRecommendationUsecase;
    FutureOr<void> _getDetailsMovie( GetMovieDetailsEvent event, Emitter<MovieDetailsState> emit)  async{
//  final result =  await getMovieDetailsUsecase.call(MovieDetailsPrameter(event.id));
    final result = await getMovieDetailsUsecase(MovieDetailsPrameter(event.id));
 result.fold((l){
 emit(state.copyWith(
  movieDetailsErrorMessage: l.errorMessage,
  movieDetailsState: RequestState.isError
 ));
 }, (r){
  emit(state.copyWith(
    movieDetails: r,
    movieDetailsState: RequestState.isLoaded
  ));
 });
}
  
  FutureOr<void> _getRecommendationMovies(GetMovieRecommendationEvent event, Emitter<MovieDetailsState> emit)async {
    final result = await getRecommendationUsecase(RecommendationParameter(event.id));
    result.fold((l){
      emit(state.copyWith(
        recommendationMoviesErrorMessage: l.errorMessage,
        recommendationMoviesState: RequestState.isError
      ),
      
      );
    }, (r){
      emit(state.copyWith(
        recommendationMovies: r,
        recommendationMoviesState: RequestState.isLoaded
      ));
    });

  }
} 


    