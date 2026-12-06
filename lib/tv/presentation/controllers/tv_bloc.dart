import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/tv/domain/usecases/get_on_air_use_case.dart';
import 'package:movie_app/tv/domain/usecases/get_popular_tv_use_case.dart';
import 'package:movie_app/tv/domain/usecases/get_top_rated_tv_use_case.dart';
import 'package:movie_app/tv/presentation/controllers/tv_event.dart';
import 'package:movie_app/tv/presentation/controllers/tv_state.dart';

class TvBloc extends Bloc<TvEvent,TvState> {
  TvBloc(this.getOnAirUseCase,this.getPopularTvUseCase,this.getTopRatedTvUseCase):super(TvState()){
    on<GetOnAirEvent>(_getOnTheAir);
    on<GetPopularTvEvent>(_getPopularTv);
    on<GetTopRatedTvEvent>(_getTopRatedTv);
  }
final GetOnAirUseCase getOnAirUseCase;
final GetTopRatedTvUseCase getTopRatedTvUseCase;
final GetPopularTvUseCase getPopularTvUseCase;

  FutureOr<void> _getOnTheAir(GetOnAirEvent event, Emitter<TvState> emit) async{
    final result = await getOnAirUseCase();
    result.fold((l){
      emit(state.copyWith(onAirTvErrorMessage: l.errorMessage,
      onAirTvState: RequestState.isError
      ));
    }, (r){
      emit(state.copyWith(
        onAirTvList: r,
        onAirTvState: RequestState.isLoaded
      ));
    });
  }

  FutureOr<void> _getPopularTv(GetPopularTvEvent event, Emitter<TvState> emit)async {
    final result = await getTopRatedTvUseCase();
    result.fold((l)=>
    emit(state.copyWith(
      popularTvState: RequestState.isError,
      popularTvErrorMessage: l.errorMessage
    ))
    , (r)=>
    emit(state.copyWith(
      popularTvState: RequestState.isLoaded,
      popularTvList: r
    ))
    );
  }

  FutureOr<void> _getTopRatedTv(GetTopRatedTvEvent event, Emitter<TvState> emit)async {
    final result = await getTopRatedTvUseCase();
    result.fold((l)=>
    emit(state.copyWith(
      topRatedTvState: RequestState.isError,
      topRatedTvErrorMessage: l.errorMessage
    ))
    , (r)=>
    emit(state.copyWith(
      topRatedTvState: RequestState.isLoaded,
      topRatedTvList: r
    ))
    );
  }
}