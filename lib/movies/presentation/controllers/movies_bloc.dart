import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movies/data/data_sources/movie_remote_data_source.dart';
import 'package:movie_app/movies/data/repositories/movie_repository.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:movie_app/movies/domain/usecases/get_now_playing_usecase.dart';
import 'package:movie_app/movies/presentation/controllers/movies_event.dart';
import 'package:movie_app/movies/presentation/controllers/movies_state.dart';

class MoviesBloc extends Bloc<MovieEvent, MoviesState> {
  MoviesBloc() : super(MoviesState()) {
    on<GetNowPlayingEvent>((event, emit) async {
      BaseRemoteDataSource baseMoviesRemoteDataSource = MovieRemoteDataSource();
      BaseMovieRepo baseMoviesRepo = MovieRepository(
        baseMoviesRemoteDataSource,
      );
      final result = await GetNowPlayingUsecase(baseMoviesRepo).excute();
      // print(result);
      emit(MoviesState(nowPlayingState: RequestState.isLoaded));
      result.fold(
        (l) {
          emit(
            MoviesState(
              nowPlayingState: RequestState.isError,
              nowPlayingMessage: l.errorMessage,
            ),
          );
        },
        (r) => emit(
          MoviesState(nowPlayingState: RequestState.isLoaded, movies: r),
        ),
      );
    });
  }
}
