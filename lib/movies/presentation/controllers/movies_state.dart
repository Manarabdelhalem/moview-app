import 'package:equatable/equatable.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';

class MoviesState extends Equatable{
  final List<Movie> movies;
  final RequestState nowPlayingState;
  final String nowPlayingMessage;
  MoviesState({
   this.nowPlayingMessage='',
   this.movies=const [],
   this.nowPlayingState=RequestState.isLoading,
  }
  );

  @override
  // TODO: implement props
  List<Object?> get props => [movies, nowPlayingState, nowPlayingMessage];
}
