import 'package:equatable/equatable.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';
import 'package:movie_app/movies/domain/entities/recommendation.dart';

class MovieDetailsState extends Equatable {
  final MovieDetails? movieDetails;
  final RequestState movieDetailsState;
  final String movieDetailsErrorMessage;
  final List<Recommendation> recommendationMovies;
  final RequestState recommendationMoviesState;
  final String recommendationMoviesErrorMessage;

  const MovieDetailsState({
    this.movieDetails,
    this.movieDetailsState = RequestState.isLoading,
    this.movieDetailsErrorMessage = '',
    this.recommendationMovies = const [],
    this.recommendationMoviesState = RequestState.isLoading,
    this.recommendationMoviesErrorMessage = '',
  });
  MovieDetailsState copyWith({
    MovieDetails? movieDetails,
    RequestState? movieDetailsState,
    String? movieDetailsErrorMessage,
    List<Recommendation>? recommendationMovies,
    RequestState? recommendationMoviesState,
    String? recommendationMoviesErrorMessage,
  }) {
    return MovieDetailsState(
      movieDetails: movieDetails ?? this.movieDetails,
      movieDetailsState: movieDetailsState ?? this.movieDetailsState,
      movieDetailsErrorMessage: movieDetailsErrorMessage ?? this.movieDetailsErrorMessage,  
      recommendationMovies: recommendationMovies ?? this.recommendationMovies,
      recommendationMoviesState: recommendationMoviesState ?? this.recommendationMoviesState,
      recommendationMoviesErrorMessage: recommendationMoviesErrorMessage ?? this.recommendationMoviesErrorMessage,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [movieDetails, movieDetailsState, movieDetailsErrorMessage, recommendationMovies, recommendationMoviesState, recommendationMoviesErrorMessage];
}
