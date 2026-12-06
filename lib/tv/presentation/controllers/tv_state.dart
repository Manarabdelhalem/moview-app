import 'package:equatable/equatable.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/tv/domain/entities/tv.dart';

class TvState  extends Equatable{
  final RequestState onAirTvState;
  final String onAirTvErrorMessage;
  final List<Tv> onAirTvList;
  final RequestState popularTvState;
  final String popularTvErrorMessage;
  final List<Tv> popularTvList;
  final RequestState topRatedTvState;
  final String topRatedTvErrorMessage;
  final List<Tv> topRatedTvList;

  TvState({
     this.onAirTvErrorMessage = '',
     this.onAirTvList= const [],
     this.onAirTvState = RequestState.isLoading,
     this.popularTvErrorMessage = '',
     this.popularTvList = const [],
     this.popularTvState = RequestState.isLoading,
     this.topRatedTvErrorMessage='',
     this.topRatedTvList=const [],
     this.topRatedTvState = RequestState.isLoading,
  });

  TvState copyWith({
    RequestState? onAirTvState,
    String? onAirTvErrorMessage,
    List<Tv>? onAirTvList,
    RequestState? popularTvState,
    String? popularTvErrorMessage,
    List<Tv>? popularTvList,
    RequestState? topRatedTvState,
    String? topRatedTvErrorMessage,
    List<Tv>? topRatedTvList,
  }) {
    return TvState(
      onAirTvState: onAirTvState ?? this.onAirTvState,
      onAirTvErrorMessage: onAirTvErrorMessage ?? this.onAirTvErrorMessage,
      onAirTvList: onAirTvList ?? this.onAirTvList,
      popularTvState: popularTvState ?? this.popularTvState,
      popularTvErrorMessage: popularTvErrorMessage ?? this.popularTvErrorMessage,
      popularTvList: popularTvList ?? this.popularTvList,
      topRatedTvState: topRatedTvState ?? this.topRatedTvState,
      topRatedTvErrorMessage: topRatedTvErrorMessage ?? this.topRatedTvErrorMessage,
      topRatedTvList: topRatedTvList ?? this.topRatedTvList,
    );
  }
  @override
  // TODO: implement props
  List<Object?> get props => [onAirTvList, onAirTvState, onAirTvErrorMessage, popularTvList, popularTvState, popularTvErrorMessage, topRatedTvList, topRatedTvState, topRatedTvErrorMessage];
}