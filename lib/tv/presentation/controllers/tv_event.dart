import 'package:equatable/equatable.dart';

abstract class TvEvent extends Equatable{
  const TvEvent();
  @override
  List<Object?> get props => [];

}

class GetOnAirEvent extends TvEvent{

}
class GetPopularTvEvent extends TvEvent{

}
class GetTopRatedTvEvent extends TvEvent{
  
}