import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/usecase/base_usecase.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movies/domain/usecases/get_now_playing_usecase.dart';
import 'package:movie_app/movies/domain/usecases/get_popular_movies_usecase.dart';
import 'package:movie_app/movies/domain/usecases/get_top_rated_use_case.dart';
import 'package:movie_app/movies/presentation/controllers/movies_event.dart';
import 'package:movie_app/movies/presentation/controllers/movies_state.dart';

class MoviesBloc extends Bloc<MovieEvent, MoviesState> {
  final GetNowPlayingUsecase getNowPlayingUseCase;
  final GetPopularMoviesUsecase getPopularMoviesUsecase;
  final GetTopRatedUseCase getTopRatedMoviesUsecase;
  MoviesBloc(this.getNowPlayingUseCase,this.getPopularMoviesUsecase,this.getTopRatedMoviesUsecase) : super(MoviesState()) {
    on<GetNowPlayingEvent>(_getNowPlayingMovies);
    on<GetPopularEvent>(_getPopularMovies);
    on<GetTopRatedEvent>(_getTopRatedMovies);
  }

  FutureOr<void>  _getNowPlayingMovies( GetNowPlayingEvent event, Emitter<MoviesState> emit)
  async{
    
     
      final result = await getNowPlayingUseCase.call(Noparameter());

      // print(result);
      result.fold(
        (l) {
          emit(
            state.copyWith(
              nowPlayingState: RequestState.isError,
              nowPlayingMessage: l.errorMessage,
            ),
          );
        },
        (r) => emit(
          state.copyWith(
            nowPlayingState: RequestState.isLoaded,
            nowPlayingMovies: r,
          ),
        ),
      );
    }
  
  FutureOr<void> _getPopularMovies(GetPopularEvent event, Emitter<MoviesState> emit) async {
    final result = await getPopularMoviesUsecase.call(Noparameter());
      result.fold((l){
        emit(state.copyWith(
          popularState: RequestState.isError,
          popularMessage: l.errorMessage
        ));
      }, (r){
        emit(state.copyWith(
          popularState: RequestState.isLoaded,
          popularMovies: r
        ));
      });
  }

  FutureOr<void> _getTopRatedMovies(GetTopRatedEvent event, Emitter<MoviesState> emit) async{
          final resault = await getTopRatedMoviesUsecase.call(Noparameter());
      resault.fold((l){
        // emit(MoviesState(
        //   topRatedState: RequestState.isError,
        //   topRatedMessage: l.errorMessage
        // ));
        emit(state.copyWith(
          topRatedState: RequestState.isError,
          topRatedMessage: l.errorMessage
        ));
      }, (r){
        // emit(MoviesState(
        //   topRatedState: RequestState.isLoaded,
        //   topRatedMovies: r
        // ));
        emit(state.copyWith(
          topRatedState: RequestState.isLoaded,
          topRatedMovies: r
        ));
      });
  }
}


